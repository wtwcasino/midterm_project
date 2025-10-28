class EmailNotifier
  def initialize(email:)
    @email = email
  end

  def send_update(shipment, event)
    puts "[Email to #{@email}]"
    puts "Subject: Shipment Update - #{shipment.tracking_number}"
    puts
    puts "Your package has been updated:"
    puts "Status: #{event.status}"
    puts "Location: #{event.location}"
    puts "Time: #{event.timestamp.strftime('%Y-%m-%d %H:%M:%S')}"
    puts
    puts "Track your package at: example.com/track/#{shipment.tracking_number}"
    puts "---"
  end
end