# frozen_string_literal: true

module RailsBand
  module ActiveSupport
    module Event
      # A wrapper for the event that is passed to `cache_read_multi.active_support`.
      class CacheReadMulti < BaseEvent
        def key
          @key ||= @event.payload.fetch(:key)
        end

        if rails_version_at_least?('6.1')
          define_method(:store) do
            @store ||= @event.payload.fetch(:store)
          end
        end

        def hits
          @hits ||= @event.payload[:hits] || []
        end

        def super_operation
          return @super_operation if defined? @super_operation

          @super_operation = @event.payload[:super_operation]
        end
      end
    end
  end
end
