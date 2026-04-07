# frozen_string_literal: true

module Rasepi
  module Resources
    class Auth
      def initialize(http) = @http = http

      def get_login_url(provider, redirect_uri:)
        "#{@http.base_url}/auth/login/#{URI.encode_www_form_component(provider)}?redirectUri=#{URI.encode_www_form_component(redirect_uri)}"
      end

      def exchange_code(code)
        tokens = @http.post_form("connect/token", { grant_type: "urn:rasepi:social", code: code })
        @http.set_tokens(tokens["access_token"], tokens["refresh_token"])
        tokens
      end

      def refresh_token(token)
        tokens = @http.post_form("connect/token", { grant_type: "refresh_token", refresh_token: token })
        @http.set_tokens(tokens["access_token"], tokens["refresh_token"])
        tokens
      end
    end
  end
end
