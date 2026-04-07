# frozen_string_literal: true

module Rasepi
  module Resources
    class ExpiryTemplates
      def initialize(http) = @http = http
      def list(active_only: true) = @http.get("expiry-templates?activeOnly=#{active_only}")
      def get_default = @http.get("expiry-templates/default")
      def get(id) = @http.get("expiry-templates/#{id}")
      def create(**params) = @http.post("expiry-templates", to_camel(params))
      def update(id, **params) = @http.put("expiry-templates/#{id}", to_camel(params))
      def delete(id) = @http.delete("expiry-templates/#{id}")
      def set_default(id) = @http.post("expiry-templates/#{id}/set-default")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Tags
      def initialize(http) = @http = http
      def list = @http.get("tags")
      def search(query) = @http.get("tags/search?q=#{URI.encode_www_form_component(query)}")
      def get(id) = @http.get("tags/#{id}")
      def create(**params) = @http.post("tags", to_camel(params))
      def update(id, **params) = @http.put("tags/#{id}", to_camel(params))
      def delete(id) = @http.delete("tags/#{id}")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Categories
      def initialize(http) = @http = http
      def list = @http.get("categories")
      def get(id) = @http.get("categories/#{id}")
      def create(**params) = @http.post("categories", to_camel(params))
      def update(id, **params) = @http.put("categories/#{id}", to_camel(params))
      def delete(id) = @http.delete("categories/#{id}")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Glossaries
      def initialize(http) = @http = http
      def list = @http.get("admin/glossaries")
      def get(id) = @http.get("admin/glossaries/#{id}")
      def create(**params) = @http.post("admin/glossaries", to_camel(params))
      def update(id, **params) = @http.put("admin/glossaries/#{id}", to_camel(params))
      def delete(id) = @http.delete("admin/glossaries/#{id}")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Languages
      def initialize(http) = @http = http
      def list = @http.get("admin/languages")
      def list_enabled = @http.get("admin/languages/enabled")
      def get_default = @http.get("admin/languages/default")
      def get(code) = @http.get("admin/languages/#{URI.encode_www_form_component(code)}")
      def create(**params) = @http.post("admin/languages", to_camel(params))
      def update(code, **params) = @http.put("admin/languages/#{URI.encode_www_form_component(code)}", to_camel(params))
      def set_default(code) = @http.put("admin/languages/#{URI.encode_www_form_component(code)}/set-default")
      def delete(code) = @http.delete("admin/languages/#{URI.encode_www_form_component(code)}")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Plugins
      def initialize(http) = @http = http
      def list = @http.get("plugins")
      def get(id) = @http.get("plugins/#{URI.encode_www_form_component(id)}")
      def enable(id) = @http.put("plugins/#{URI.encode_www_form_component(id)}/enable")
      def disable(id) = @http.put("plugins/#{URI.encode_www_form_component(id)}/disable")
      def list_translation_providers = @http.get("plugins/translation-providers")
    end

    class Users
      def initialize(http) = @http = http
      def get_me = @http.get("users/me")
      def list = @http.get("users")
      def set_preferred_language(code) = @http.put("users/me/preferred-language", { languageCode: code })
      def clear_preferred_language = @http.delete("users/me/preferred-language")
      def invite(email, role: "Member") = @http.post("users/invite", { email: email, role: role })
      def list_invitations = @http.get("users/invitations")
    end

    class Groups
      def initialize(http) = @http = http
      def list = @http.get("groups")
      def create(**params) = @http.post("groups", to_camel(params))
      def update(id, **params) = @http.put("groups/#{id}", to_camel(params))
      def delete(id) = @http.delete("groups/#{id}")
      private
      def to_camel(h) = h.transform_keys { |k| k.to_s.gsub(/_([a-z])/) { $1.upcase }.to_sym }
    end

    class Notifications
      def initialize(http) = @http = http
      def get_expiry_warnings = @http.get("notifications/expiry-warnings")
      def acknowledge(id) = @http.post("notifications/#{id}/acknowledge")
      def bulk_renew(entry_ids) = @http.post("notifications/bulk-renew", { entryIds: entry_ids })
    end

    class Freshness
      def initialize(http) = @http = http
      def get_score(entry_id) = @http.get("entries/#{entry_id}/freshness")
      def get_signals(entry_id) = @http.get("entries/#{entry_id}/freshness/signals")
      def recalculate(entry_id) = @http.post("entries/#{entry_id}/freshness/recalculate")
      def get_personal_dashboard = @http.get("expiry-dashboard/me")
    end

    class Billing
      def initialize(http) = @http = http
      def get_subscription = @http.get("billing/subscription")
      def get_usage = @http.get("billing/usage")
    end
  end
end
