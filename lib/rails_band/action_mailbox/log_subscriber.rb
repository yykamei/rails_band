# frozen_string_literal: true

require 'rails_band/action_mailbox/event/process'

module RailsBand
  module ActionMailbox
    # The custom LogSubscriber for ActionMailbox.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :action_mailbox

      def process(event)
        consumer_of(__method__)&.call(Event::Process.new(event))
      end
    end
  end
end
