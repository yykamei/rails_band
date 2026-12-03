# frozen_string_literal: true

module RailsBand
  # The base class of each Event class.
  #
  # Subclasses wrap an ActiveSupport::Notifications::Event and expose payload
  # values as public methods. #to_h and #slice return those values together
  # with the common notification attributes.
  #
  #   event = RailsBand::ActionController::Event::ProcessAction.new(notification)
  #   event.slice(:controller, :action)
  class BaseEvent
    attr_reader :name, :time, :end, :transaction_id,
                :cpu_time, :idle_time, :allocations, :duration

    # @param event [ActiveSupport::Notifications::Event]
    def initialize(event)
      @event = event
      @name = event.name
      @time = event.time
      @end = event.end
      @transaction_id = event.transaction_id
      @cpu_time = event.cpu_time
      @idle_time = event.idle_time
      @allocations = event.allocations
      @duration = event.duration
    end

    def to_h
      @to_h ||= {
        name: @name, time: @time, end: @end, transaction_id: @transaction_id,
        cpu_time: @cpu_time, idle_time: @idle_time, allocations: @allocations, duration: @duration
      }.merge!(
        # Public methods of the event subclass are payload keys, so helper
        # methods must stay private.
        public_methods(false).to_h do |meth|
          [meth, public_send(meth)]
        end
      )
    end

    def slice(*args)
      to_h.slice(*args)
    end

    # Event classes use this to define attributes that only exist on newer
    # Rails releases.
    def self.rails_version_at_least?(version)
      Gem::Version.new(Rails.version) >= Gem::Version.new(version)
    end
    private_class_method :rails_version_at_least?
  end
end
