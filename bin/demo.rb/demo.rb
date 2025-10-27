#!/usr/bin/env ruby
$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))

require "package_tracker"

include PackageTracker
include PackageTracker::Packages
include PackageTracker::Events
include PackageTracker::Notifiers

standard = StandardPackage.new(weight_kg: 3, origin: "Dallas", destination: "Austin", sender: "Alice", recipient: "Bob")
express  = ExpressPackage.new(weight_kg: 2, origin: "Houston", destination: "San Antonio", sender: "Cathy", recipient: "Dan")
overnight = OvernightPackage.new(weight_kg: 1, origin: "El Paso", destination: "Lubbock", sender: "Eve", recipient: "Frank")

puts standard.human_label
puts express.human_label
puts overnight.human_label
puts "Standard cost: $#{standard.shipping_cost}"
puts "Express cost:  $#{express.shipping_cost}"
puts "Overnight cost:$#{overnight.shipping_cost}"

shipment = Shipment.new(id: "SHP-001", carrier: "Acme")
shipment.add_package(express)

repo     = Repositories::InMemory.new
notifier = EmailNotifier.new
service  = TrackingService.new(repo: repo, notifier: notifier)

service.record_event_for(express, PickedUp.new(location: "Houston"))
sleep 1
service.record_event_for(express, InTransit.new(location: "San Marcos"))
sleep 1
service.record_event_for(express, Delivered.new(location: "San Antonio"))

puts "Final events:"
puts service.track(express).map(&:to_s)
