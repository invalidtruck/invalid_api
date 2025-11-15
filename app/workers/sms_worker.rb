require_relative "../config/environment"

SMS_QUEUE.subscribe(block: true) do |delivery_info, properties, body|
  data = JSON.parse(body)
  to = data["to"]
  body = data["body"]

  # Simular el envío de SMS
  puts "Enviando SMS a #{to}: #{body}"

  # Acknowledge the message
  SMS_QUEUE.ack(delivery_info.delivery_tag)
end
