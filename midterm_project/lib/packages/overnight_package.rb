require_relative "package"

class OvernightPackage < Package
  BASE_RATE   = 5.00
  RATE_PER_KG = 2.50
  OVERNIGHT_FEE = 20.00

  def shipping_cost
    BASE_RATE + (weight_kg * RATE_PER_KG) + OVERNIGHT_FEE
  end
end