# frozen_string_literal: true

module Rasepi
  module Resources
    class AI
      def initialize(http) = @http = http

      def search(**params) = @http.post("ai/search", to_camel(params))
      def create_conversation(title: nil) = @http.post("ai/conversations", { title: title })
      def list_conversations(include_archived: false) = @http.get("ai/conversations?includeArchived=#{include_archived}")
      def get_conversation(id) = @http.get("ai/conversations/#{id}")
      def delete_conversation(id) = @http.delete("ai/conversations/#{id}")
      def send_message(conversation_id, **params) = @http.post("ai/conversations/#{conversation_id}/messages", to_camel(params))

      private

      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end
  end
end
