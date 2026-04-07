# frozen_string_literal: true

module Rasepi
  module Resources
    class Analytics
      def initialize(http) = @http = http

      def get_summary(entry_id) = @http.get("analytics/entries/#{entry_id}/summary")

      def get_events(entry_id, skip: 0, take: 50, event_type: nil)
        path = "analytics/entries/#{entry_id}/events?skip=#{skip}&take=#{take}"
        path += "&eventType=#{URI.encode_www_form_component(event_type)}" if event_type
        @http.get(path)
      end

      def report_time_spent(entry_id, seconds, language: nil)
        body = { seconds: seconds }
        body[:language] = language if language
        @http.post("analytics/entries/#{entry_id}/time-spent", body)
      end
    end
  end
end
