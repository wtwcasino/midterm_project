module PackageTracker
  class Shipment
    attr_reader :id, :carrier, :packages

    def initialize(id:, carrier:)
      @id = id
      @carrier = carrier
      @packages = []
    end

    # add a package object to this shipment
    def add_package(pkg)
      raise ArgumentError, "package required" unless pkg
      @packages << pkg
      self
    end

    # remove a package if needed
    def remove_package(pkg)
      @packages.delete(pkg)
    end

    # number of packages currently in the shipment
    def package_count
      @packages.size
    end

    # whether the shipment has any packages
    def empty?
      @packages.empty?
    end

    # total combined weight of all packages
    def total_weight
      @packages.sum(&:weight_kg)
    end

    # total combined shipping cost of all packages
    def total_cost
      @packages.sum(&:shipping_cost)
    end
  end
end
