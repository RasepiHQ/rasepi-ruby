# frozen_string_literal: true

module Rasepi
  class Client
    attr_reader :auth, :hubs, :entries, :translations, :analytics, :ai, :portal, :sharing,
                :expiry_templates, :tags, :categories, :glossaries, :languages, :plugins,
                :users, :groups, :notifications, :freshness, :billing

    def initialize(**opts)
      http = HttpClient.new(**opts)
      @auth = Resources::Auth.new(http)
      @hubs = Resources::Hubs.new(http)
      @entries = Resources::Entries.new(http)
      @translations = Resources::Translations.new(http)
      @analytics = Resources::Analytics.new(http)
      @ai = Resources::AI.new(http)
      @portal = Resources::Portal.new(http)
      @sharing = Resources::Sharing.new(http)
      @expiry_templates = Resources::ExpiryTemplates.new(http)
      @tags = Resources::Tags.new(http)
      @categories = Resources::Categories.new(http)
      @glossaries = Resources::Glossaries.new(http)
      @languages = Resources::Languages.new(http)
      @plugins = Resources::Plugins.new(http)
      @users = Resources::Users.new(http)
      @groups = Resources::Groups.new(http)
      @notifications = Resources::Notifications.new(http)
      @freshness = Resources::Freshness.new(http)
      @billing = Resources::Billing.new(http)
    end
  end
end
