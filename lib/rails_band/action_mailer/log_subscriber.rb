# frozen_string_literal: true

require 'rails_band/action_mailer/event/deliver'
require 'rails_band/action_mailer/event/process'

module RailsBand
  module ActionMailer
    # The custom LogSubscriber for ActionMailer.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :action_mailer

      def deliver(event)
        consumer_of(__method__)&.call(Event::Deliver.new(event))
      end

      def process(event)
        consumer_of(__method__)&.call(Event::Process.new(event))
      end
    end
  end
end
