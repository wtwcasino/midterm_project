#!/usr/bin/env ruby
require_relative "../lib/package_tracker"

puts "=== Package Delivery Tracking System Demo ==="
puts
puts "Creating packages..."

std = StandardPackage.new(
  weight_kg: 2.5, origin: "New York", destination: "Los Angeles",
  sender: "Alice", recipient: "Bob"
)
exp = ExpressPackage.new(
  weight_kg: 3.0, origin: "Boston", destination: "Miami",
  sender: "Carol", recipient: "Dave"
)

puts "1. #{std.human_label}"
puts "2. #{exp.human_label}"
puts
puts "Estimated shipping costs:"
puts "1. (Standard): $#{format('%.2f', std.shipping_cost)}"
puts "2. (Express):  $#{format('%.2f', exp.shipping_cost)}"
puts

puts "Creating shipment with ConsoleNotifier..."
console  = ConsoleNotifier.new
shipment = Shipment.new(package: exp, notifier: console)
puts "Shipment created: #{shipment.tracking_number}"
puts
puts "Tracking package journey..."

t1 = Time.new(2025, 1, 15, 10, 0, 0)
t2 = Time.new(2025, 1, 15, 12, 30, 0)
t3 = Time.new(2025, 1, 15, 14, 30, 0)

shipment.update_status("picked_up",  "New York",    at: t1)
shipment.update_status("in_transit", "Chicago",     at: t2)
shipment.update_status("delivered",  "Los Angeles", at: t3)

puts
puts "Current status: #{shipment.current_status}"
puts "Total events: #{shipment.events.count}"
puts

puts "Creating shipment with SmsNotifier..."
sms      = SmsNotifier.new(phone: "+1-555-123-4567")
sms_ship = Shipment.new(package: std, notifier: sms)
puts "Shipment created: #{sms_ship.tracking_number}"
sms_ship.update_status("picked_up", "New York", at: Time.new(2025,1,15,10,15,0))
sms_ship.update_status("delivered", "Boston",   at: Time.new(2025,1,15,16,0,0))
puts
puts "Demo complete!"

puts
puts "Creating shipment with EmailNotifier..."
email = EmailNotifier.new(email: "customer@example.com")
email_ship = Shipment.new(package: exp, notifier: email)
email_ship.update_status("picked_up", "Boston", at: Time.new(2025,1,15,10,0,0))
email_ship.update_status("delivered", "Miami", at: Time.new(2025,1,15,14,0,0))