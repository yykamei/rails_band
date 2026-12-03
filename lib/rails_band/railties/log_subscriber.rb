# frozen_string_literal: true

require 'rails_band/railties/event/load_config_initializer'

module RailsBand
  module Railties
    # LogSubscriber is responsible for calling the user-specified consumer for railties events.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :railties

      def load_config_initializer(event)
        consumer_of(__method__)&.call(Event::LoadConfigInitializer.new(event))
      end
    end
  end
end
