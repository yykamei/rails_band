# frozen_string_literal: true

module RailsBand
  module ActiveRecord
    module Event
      # A wrapper for the event that is passed to `checkout_wait.active_record`.
      class CheckoutWait < BaseEvent
        def connection_pool
          @connection_pool ||= @event.payload.fetch(:connection_pool)
        end

        def checkout_timeout
          @checkout_timeout ||= @event.payload.fetch(:checkout_timeout)
        end
      end
    end
  end
end
