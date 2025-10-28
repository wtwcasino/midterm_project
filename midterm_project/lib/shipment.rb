require_relative "tracking_event"

class Shipment
  attr_reader :tracking_number

  def initialize(package:, notifier:)
    @package  = package
    @notifier = notifier
    @tracking_number = "TRK#{Time.now.to_i}#{rand(1000..9999)}"
    @events = []
  end

  def current_status
    @events.empty? ? "not_yet_shipped" : @events.last.status
  end

  def events
    @events.dup
  end

  def estimated_cost
    @package.shipping_cost
  end

  def update_status(status, location, at: Time.now, notes: nil)
    event = TrackingEvent.new(status: status, location: location, timestamp: at, notes: notes)
    @events << event
    @notifier.send_update(self, event) if @notifier.respond_to?(:send_update)
    event
  end
end