class ConsoleNotifier
  def send_update(shipment, event)
    puts "#{event.to_s} | Shipment #{shipment.tracking_number}"
  end
end