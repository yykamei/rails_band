# frozen_string_literal: true

require 'rails_band/action_cable/event/perform_action'
require 'rails_band/action_cable/event/transmit'
require 'rails_band/action_cable/event/transmit_subscription_confirmation'
require 'rails_band/action_cable/event/transmit_subscription_rejection'
require 'rails_band/action_cable/event/broadcast'

module RailsBand
  module ActionCable
    # The custom LogSubscriber for ActionCable.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :action_cable

      def perform_action(event)
        consumer_of(__method__)&.call(Event::PerformAction.new(event))
      end

      def transmit(event)
        consumer_of(__method__)&.call(Event::Transmit.new(event))
      end

      def transmit_subscription_confirmation(event)
        consumer_of(__method__)&.call(Event::TransmitSubscriptionConfirmation.new(event))
      end

      def transmit_subscription_rejection(event)
        consumer_of(__method__)&.call(Event::TransmitSubscriptionRejection.new(event))
      end

      def broadcast(event)
        consumer_of(__method__)&.call(Event::Broadcast.new(event))
      end
    end
  end
end
