# frozen_string_literal: true

module Rasepi
  module Resources
    class Translations
      def initialize(http) = @http = http

      def list(entry_id) = @http.get("entries/#{entry_id}/translations")
      def get(entry_id, language) = @http.get("entries/#{entry_id}/translations/#{enc(language)}")

      def create(entry_id, language, **params)
        @http.post("entries/#{entry_id}/translations/#{enc(language)}", to_camel(params))
      end

      def get_status(entry_id, language) = @http.get("entries/#{entry_id}/translations/#{enc(language)}/status")
      def get_stale_blocks(entry_id, language) = @http.get("entries/#{entry_id}/translations/#{enc(language)}/stale-blocks")
      def mark_up_to_date(entry_id, language) = @http.put("entries/#{entry_id}/translations/#{enc(language)}/mark-uptodate")
      def delete(entry_id, language) = @http.delete("entries/#{entry_id}/translations/#{enc(language)}")

      private

      def enc(v) = URI.encode_www_form_component(v)
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end
  end
end
