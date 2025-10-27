require relative "../package"

module PackageTracker
  module Packages
    class OvernightPackage < Package
      def shipping_cost
        20.0 + 3.50 * weight_kg
      end
    end
  end
end