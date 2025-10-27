module PackageTracker
  class Package 
    attr_reader :weight_kg, :origin, :destination, :sender, :recipient, :events

    def initialize(weight_kg:, origin:, destination:, sender:, recipient:)
      @weight_kg = Float(weight_kg)
      @origin = origin
      @destination = destination
      @sender = sender
      @recipient = recipient
      @events = []
    end

    def add_event(event) = @events << event

    def shipping_cost
      raise NotImplementedError, "#{self.class} must implement #shipping_cost"
    end

    def human_label
      "#{self.class.name.split('::').last}: " \
      "#{format('%.2f', weight_kg)}kg from #{origin} to #{destination}" \
      "(#{sender} -> #{recipient})"
    end
  end
end