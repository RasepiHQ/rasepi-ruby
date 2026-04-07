# frozen_string_literal: true

require "faraday"
require "json"
require "uri"

module Rasepi
  class HttpClient
    attr_reader :base_url

    def initialize(base_url:, access_token: nil, refresh_token: nil, dev_token: nil, timeout: 30, max_retries: 3, retry_delay: 1.0, on_token_refreshed: nil)
      @base_url = base_url.chomp("/")
      @access_token = access_token
      @refresh_token = refresh_token
      @dev_token = dev_token
      @max_retries = max_retries
      @retry_delay = retry_delay
      @on_token_refreshed = on_token_refreshed

      @conn = Faraday.new(url: @base_url) do |f|
        f.options.timeout = timeout
        f.request :json
        f.response :json, content_type: /\bjson$/
      end
    end

    def set_tokens(access_token, refresh_token = nil)
      @access_token = access_token
      @refresh_token = refresh_token if refresh_token
    end

    def get(path)
      request(:get, path)
    end

    def post(path, body = nil)
      request(:post, path, body)
    end

    def put(path, body = nil)
      request(:put, path, body)
    end

    def delete(path)
      request(:delete, path)
    end

    def post_form(path, params)
      request_form(:post, path, params)
    end

    private

    def request(method, path, body = nil)
      attempts = 0
      loop do
        response = @conn.send(method, path) do |req|
          apply_auth(req)
          req.body = body.to_json if body && method != :get
        end

        # Auto-refresh on 401
        if response.status == 401 && @refresh_token && attempts == 0
          if try_refresh_token
            attempts += 1
            next
          end
        end

        # Retry on 429 or 5xx
        if (response.status == 429 || response.status >= 500) && attempts < @max_retries
          retry_after = (response.headers["Retry-After"]&.to_f || @retry_delay * (attempts + 1))
          sleep(retry_after)
          attempts += 1
          next
        end

        raise ApiError.new(response.status, response.body.to_s) if response.status >= 400
        return nil if response.status == 204
        return response.body

      rescue Faraday::ConnectionFailed, Faraday::TimeoutError
        raise if attempts >= @max_retries
        sleep(@retry_delay * (attempts + 1))
        attempts += 1
      end
    end

    def request_form(method, path, params)
      response = @conn.send(method, path) do |req|
        req.body = URI.encode_www_form(params)
        req.headers["Content-Type"] = "application/x-www-form-urlencoded"
      end
      raise ApiError.new(response.status, response.body.to_s) if response.status >= 400
      response.body
    end

    def apply_auth(req)
      if @dev_token
        req.headers["Authorization"] = "Bearer dev-token-#{@dev_token[:tenant_id]}:#{@dev_token[:user_id]}"
      elsif @access_token
        req.headers["Authorization"] = "Bearer #{@access_token}"
      end
    end

    def try_refresh_token
      return false unless @refresh_token

      response = @conn.post("connect/token") do |req|
        req.body = URI.encode_www_form(grant_type: "refresh_token", refresh_token: @refresh_token)
        req.headers["Content-Type"] = "application/x-www-form-urlencoded"
      end

      return false unless response.status == 200

      tokens = response.body
      @access_token = tokens["access_token"]
      @refresh_token = tokens["refresh_token"] || @refresh_token
      @on_token_refreshed&.call(tokens)
      true
    rescue StandardError
      false
    end
  end
end
