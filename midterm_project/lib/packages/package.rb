class Package
  attr_reader :weight_kg, :origin, :destination, :sender, :recipient

  def initialize(weight_kg:, origin:, destination:, sender:, recipient:)
    @weight_kg, @origin, @destination, @sender, @recipient =
      weight_kg, origin, destination, sender, recipient
  end

  def shipping_cost
    raise NotImplementedError, "subclass must implement shipping_cost"
  end

  def human_label
    "#{self.class.name.gsub(/([a-z])([A-Z])/,'\1 \2')}: " \
    "#{format('%.1f', weight_kg)}kg from #{origin} to #{destination}"
  end
end