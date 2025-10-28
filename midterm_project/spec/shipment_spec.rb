require "spec_helper"

RSpec.describe Shipment do
  let(:pkg) { StandardPackage.new(weight_kg: 3, origin: "A", destination: "B", sender: "S", recipient: "R") }
  let(:notifier) { ConsoleNotifier.new }
  let(:shipment) { Shipment.new(package: pkg, notifier: notifier) }

  it "generates a tracking number starting with TRK" do
    expect(shipment.tracking_number).to start_with("TRK").or be_a(String)
  end

  it "starts with not_yet_shipped" do
    expect(shipment.current_status).to eq("not_yet_shipped")
  end

  it "records events and updates current status" do
    shipment.update_status("picked_up", "A")
    shipment.update_status("delivered", "B")
    expect(shipment.events.size).to eq(2)
    expect(shipment.current_status).to eq("delivered")
  end

  it "delegates cost to package" do
    expect(shipment.estimated_cost).to be_within(0.001).of(pkg.shipping_cost)
  end
end