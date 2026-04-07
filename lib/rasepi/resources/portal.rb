# frozen_string_literal: true

module Rasepi
  module Resources
    class Portal
      def initialize(http) = @http = http

      def get_feed = @http.get("read/portal/feed")
      def get_pinned = @http.get("read/portal/pinned")
      def get_popular(limit: 10) = @http.get("read/portal/popular?limit=#{limit}")
      def get_recently_viewed(limit: 8) = @http.get("read/portal/recently-viewed?limit=#{limit}")
      def get_recently_updated(limit: 10) = @http.get("read/portal/recently-updated?limit=#{limit}")
      def get_starred = @http.get("read/portal/starred")
      def get_topics = @http.get("read/topics")
      def get_topic(key) = @http.get("read/topics/#{enc(key)}")

      def get_content(topic_key, content_key, language: nil)
        path = "read/topics/#{enc(topic_key)}/content/#{enc(content_key)}"
        path += "?lang=#{enc(language)}" if language
        @http.get(path)
      end

      def search(query, topic_key: nil, limit: 20)
        path = "read/search?q=#{enc(query)}&limit=#{limit}"
        path += "&topicKey=#{enc(topic_key)}" if topic_key
        @http.get(path)
      end

      private

      def enc(v) = URI.encode_www_form_component(v)
    end
  end
end
