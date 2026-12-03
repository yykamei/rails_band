# frozen_string_literal: true

module RailsBand
  # DeprecationSubscriber is responsible for logging deprecation warnings.
  class DeprecationSubscriber < EventSubscriber
    # DeprecationEvent is a wrapper around a deprecation notification event.
    class DeprecationEvent < BaseEvent
      def message
        @message ||= @event.payload.fetch(:message)
      end

      def callstack
        @callstack ||= @event.payload.fetch(:callstack)
      end

      def gem_name
        @gem_name ||= @event.payload.fetch(:gem_name)
      end

      def deprecation_horizon
        @deprecation_horizon ||= @event.payload.fetch(:deprecation_horizon)
      end
    end

    mattr_accessor :consumers
    self.notification_namespace = :rails
    self.consumer_group = :deprecation

    def deprecation(event)
      consumer_of(__method__)&.call(DeprecationEvent.new(event))
    end
  end
end
