$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))
require "package_tracker"

RSpec.describe PackageTracker::Packages::ExpressPackage do
  it "computes cost" do
    p = described_class.new(weight_kg: 3, origin: "NY", destination: "LA", sender: "A", recipient: "B")
    expect(p.shipping_cost).to eq(10.0 + 2.0 * 3)
  end
end
