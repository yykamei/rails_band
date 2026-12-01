# frozen_string_literal: true

require 'test_helper'

if Gem::Version.new(Rails.version) >= Gem::Version.new('8.2.0.alpha')
  class CheckoutWaitTest < ActiveSupport::TestCase
    include CommonBaseEventTests

    setup do
      @event = nil
      RailsBand::ActiveRecord::LogSubscriber.consumers = {
        'checkout_wait.active_record': ->(event) { @event = event }
      }

      # Use a dedicated pool so saturating it does not disturb the shared dummy
      # app pool.
      base_config = ActiveRecord::Base.connection_pool.db_config
      db_config = ActiveRecord::DatabaseConfigurations::HashConfig.new(
        base_config.env_name,
        base_config.name,
        base_config.configuration_hash.merge(pool: 1, checkout_timeout: 0.01)
      )
      @pool = ActiveRecord::ConnectionAdapters::ConnectionPool.new(
        ActiveRecord::ConnectionAdapters::PoolConfig.new(ActiveRecord::Base, db_config, :writing, :default)
      )
    end

    teardown do
      @pool.disconnect!
    end

    def event_name
      'checkout_wait.active_record'
    end

    def trigger_event
      @pool.checkout
      @pool.checkout
    rescue ActiveRecord::ConnectionTimeoutError
      nil
    end

    test 'calls #to_h' do
      trigger_event

      %i[name time end transaction_id cpu_time idle_time allocations duration connection_pool
         checkout_timeout].each do |key|
        assert_includes @event.to_h, key
      end
    end

    test 'calls #slice' do
      trigger_event

      assert_equal({ name: 'checkout_wait.active_record' }, @event.slice(:name))
    end

    test 'returns an instance of CheckoutWait' do
      trigger_event

      assert_instance_of RailsBand::ActiveRecord::Event::CheckoutWait, @event
    end

    test 'returns connection_pool' do
      trigger_event

      assert_same @pool, @event.connection_pool
    end

    test 'returns checkout_timeout' do
      trigger_event

      assert_equal @pool.checkout_timeout, @event.checkout_timeout
    end
  end
end
