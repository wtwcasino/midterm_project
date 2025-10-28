class TrackingEvent
  attr_reader :status, :location, :timestamp, :notes

  def initialize(status:, location:, timestamp:, notes: nil)
    @status, @location, @timestamp, @notes =
      status, location, timestamp, notes
  end

  def to_s
    "[#{timestamp.strftime('%Y-%m-%d %H:%M:%S')}] #{status} at #{location}"
  end
end