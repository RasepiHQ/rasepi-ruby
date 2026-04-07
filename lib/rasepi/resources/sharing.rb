# frozen_string_literal: true

module Rasepi
  module Resources
    class Sharing
      def initialize(http) = @http = http

      def create(content_key, expires_at: nil)
        body = {}
        body[:expiresAt] = expires_at if expires_at
        @http.post("read/content/#{enc(content_key)}/share", body)
      end

      def list(content_key) = @http.get("read/content/#{enc(content_key)}/share")
      def revoke(content_key, link_id) = @http.delete("read/content/#{enc(content_key)}/share/#{link_id}")

      def get_shared_content(token, language: nil)
        path = "read/shared/#{enc(token)}"
        path += "?lang=#{enc(language)}" if language
        @http.get(path)
      end

      private

      def enc(v) = URI.encode_www_form_component(v)
    end
  end
end
