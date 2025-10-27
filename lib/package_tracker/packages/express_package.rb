require_relative "../package"

module PackageTracker
  module Packages
    class ExpressPackage < Package 
      def shipping_cost
        10.0 + 2.00 * weight_kg
      end
    end
  end
end