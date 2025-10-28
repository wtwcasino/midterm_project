require_relative "package"

class StandardPackage < Package
  BASE_RATE   = 5.00
  RATE_PER_KG = 2.50

  def shipping_cost
    BASE_RATE + (weight_kg * RATE_PER_KG)
  end
end