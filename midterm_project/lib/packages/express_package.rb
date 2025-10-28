require_relative "package"

class ExpressPackage < Package
  BASE_RATE        = 5.00
  RATE_PER_KG      = 2.50
  EXPRESS_MULTIPLIER = 1.5

  def shipping_cost
    (BASE_RATE + (weight_kg * RATE_PER_KG)) * EXPRESS_MULTIPLIER
  end
end