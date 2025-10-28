class SmsNotifier
  def initialize(phone:)
    @phone = phone
  end

  def send_update(shipment, event)
    puts "[SMS to #{@phone}]: Your package #{shipment.tracking_number} " \
         "is now #{event.status} at #{event.location} " \
         "(#{event.timestamp.strftime('%Y-%m-%d %H:%M:%S')})"
  end
end