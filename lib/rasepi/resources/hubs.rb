# frozen_string_literal: true

module Rasepi
  module Resources
    class Hubs
      def initialize(http) = @http = http

      def list = @http.get("hubs")
      def get(key) = @http.get("hubs/#{enc(key)}")
      def create(**params) = @http.post("hubs", to_camel(params))
      def update(key, **params) = @http.put("hubs/#{enc(key)}", to_camel(params))
      def delete(key) = @http.delete("hubs/#{enc(key)}")
      def transfer_ownership(key, new_owner_id) = @http.post("hubs/#{enc(key)}/transfer-ownership", { newOwnerId: new_owner_id })
      def reorder_entries(key, entries) = @http.put("hubs/#{enc(key)}/entries/reorder", { entries: entries })
      def list_memberships(hub_id) = @http.get("hubs/#{hub_id}/memberships")
      def add_user_membership(hub_id, user_id, role) = @http.post("hubs/#{hub_id}/memberships/users", { userId: user_id, role: role })
      def add_group_membership(hub_id, group_id, role) = @http.post("hubs/#{hub_id}/memberships/groups", { groupId: group_id, role: role })
      def remove_membership(hub_id, membership_id) = @http.delete("hubs/#{hub_id}/memberships/#{membership_id}")

      private

      def enc(v) = URI.encode_www_form_component(v)
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end
  end
end
