# frozen_string_literal: true

module Rasepi
  class ApiError < StandardError
    attr_reader :status_code, :response_body

    def initialize(status_code, response_body)
      @status_code = status_code
      @response_body = response_body
      super("Rasepi API error (#{status_code}): #{response_body}")
    end
  end
end
