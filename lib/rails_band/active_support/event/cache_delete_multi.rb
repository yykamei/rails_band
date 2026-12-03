# frozen_string_literal: true

module RailsBand
  module ActiveSupport
    module Event
      # A wrapper for the event that is passed to `cache_delete_multi.active_support`.
      class CacheDeleteMulti < BaseEvent
        def key
          @key ||= @event.payload.fetch(:key)
        end

        if rails_version_at_least?('6.1')
          define_method(:store) do
            @store ||= @event.payload.fetch(:store)
          end
        end
      end
    end
  end
end
