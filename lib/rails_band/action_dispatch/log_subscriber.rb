# frozen_string_literal: true

require 'rails_band/action_dispatch/event/process_middleware'
require 'rails_band/action_dispatch/event/redirect'
require 'rails_band/action_dispatch/event/request'

module RailsBand
  module ActionDispatch
    # The custom LogSubscriber for ActionDispatch.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :action_dispatch

      def process_middleware(event)
        consumer_of(__method__)&.call(Event::ProcessMiddleware.new(event))
      end

      def redirect(event)
        consumer_of(__method__)&.call(Event::Redirect.new(event))
      end

      def request(event)
        consumer_of(__method__)&.call(Event::Request.new(event))
      end
    end
  end
end
