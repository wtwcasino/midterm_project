require_relative "../package"

module PackageTracker 
  module Packages
    class StandardPackage < Package
      def shipping_cost
        5.0 + 1.20 * weight_kg
      end
    end
  end
end