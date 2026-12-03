# frozen_string_literal: true

require 'rails_band/active_record/event/sql'
require 'rails_band/active_record/event/instantiation'
require 'rails_band/active_record/event/strict_loading_violation'
require 'rails_band/active_record/event/start_transaction'
require 'rails_band/active_record/event/transaction'
require 'rails_band/active_record/event/checkout_wait'
require 'rails_band/active_record/event/deprecated_association'

module RailsBand
  module ActiveRecord
    # The custom LogSubscriber for ActiveRecord.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :active_record

      def strict_loading_violation(event)
        consumer_of(__method__)&.call(Event::StrictLoadingViolation.new(event))
      end

      def sql(event)
        consumer_of(__method__)&.call(Event::Sql.new(event))
      end

      def instantiation(event)
        consumer_of(__method__)&.call(Event::Instantiation.new(event))
      end

      def start_transaction(event)
        consumer_of(__method__)&.call(Event::StartTransaction.new(event))
      end

      def transaction(event)
        consumer_of(__method__)&.call(Event::Transaction.new(event))
      end

      def checkout_wait(event)
        consumer_of(__method__)&.call(Event::CheckoutWait.new(event))
      end

      def deprecated_association(event)
        consumer_of(__method__)&.call(Event::DeprecatedAssociation.new(event))
      end
    end
  end
end
