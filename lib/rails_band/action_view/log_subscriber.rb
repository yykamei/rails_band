# frozen_string_literal: true

require 'rails_band/action_view/event/render_template'
require 'rails_band/action_view/event/render_partial'
require 'rails_band/action_view/event/render_collection'
require 'rails_band/action_view/event/render_layout'

module RailsBand
  module ActionView
    # The custom LogSubscriber for ActionView.
    class LogSubscriber < EventSubscriber
      mattr_accessor :consumers
      self.notification_namespace = :action_view

      def render_template(event)
        consumer_of(__method__)&.call(Event::RenderTemplate.new(event))
      end

      def render_partial(event)
        consumer_of(__method__)&.call(Event::RenderPartial.new(event))
      end

      def render_collection(event)
        consumer_of(__method__)&.call(Event::RenderCollection.new(event))
      end

      def render_layout(event)
        consumer_of(__method__)&.call(Event::RenderLayout.new(event))
      end
    end
  end
end
