# frozen_string_literal: true

module Rasepi
  module Resources
    class Entries
      def initialize(http) = @http = http

      def list_by_hub(hub_key) = @http.get("entries/hubs/#{enc(hub_key)}")
      def get_root_entry(hub_key) = @http.get("entries/hubs/#{enc(hub_key)}/root-entry")
      def get(id) = @http.get("entries/#{id}")
      def create(**params) = @http.post("entries", to_camel(params))

      def update(id, language: nil, **params)
        path = "entries/#{id}"
        path += "?language=#{enc(language)}" if language
        @http.put(path, to_camel(params))
      end

      def publish(id) = @http.post("entries/#{id}/publish")
      def renew(id) = @http.put("entries/#{id}/renew")
      def delete(id) = @http.delete("entries/#{id}")
      def list_expired = @http.get("entries/expired")
      def list_permissions(entry_id) = @http.get("entries/#{entry_id}/permissions")
      def add_user_permission(entry_id, user_id, level) = @http.post("entries/#{entry_id}/permissions/users", { userId: user_id, permissionLevel: level })
      def add_group_permission(entry_id, group_id, level) = @http.post("entries/#{entry_id}/permissions/groups", { groupId: group_id, permissionLevel: level })
      def remove_permission(entry_id, permission_id) = @http.delete("entries/#{entry_id}/permissions/#{permission_id}")

      private

      def enc(v) = URI.encode_www_form_component(v)
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end
  end
end
