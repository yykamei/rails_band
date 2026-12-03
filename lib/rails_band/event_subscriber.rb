# frozen_string_literal: true

module RailsBand
  # EventSubscriber is the base class for rails_band's subscribers.
  #
  # It resolves the configured consumer for a notification method in the order
  # of the exact event name, the declared consumer group, and :default. A
  # subclass declares its notification namespace and keeps its own
  # `mattr_accessor :consumers`: mattr_accessor uses a class variable, so
  # defining it here would make every subscriber share one consumer hash.
  #
  # class RailsBand::ActionController::LogSubscriber < EventSubscriber
  #   mattr_accessor :consumers
  #   self.notification_namespace = :action_controller
  #
  #   def process_action(event)
  #     consumer_of(__method__)&.call(Event::ProcessAction.new(event))
  #   end
  # end
  class EventSubscriber < ::ActiveSupport::LogSubscriber
    class << self
      attr_accessor :notification_namespace
      attr_writer :consumer_group

      def consumer_group
        @consumer_group || notification_namespace
      end
    end

    private

    def consumer_of(sub_event)
      consumers[:"#{sub_event}.#{self.class.notification_namespace}"] ||
        consumers[self.class.consumer_group] ||
        consumers[:default]
    end
  end
end
