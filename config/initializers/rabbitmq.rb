require "bunny"
require "dotenv/load"

module RabbitMQ
  def self.connection
    @connection ||= Bunny.new(ENV["RABBITMQ_URL"] || "amqp://guest:guest@localhost:5672").tap do |conn|
      conn.start
    end
  end

  def self.channel
    @channel ||= connection.create_channel
  end

  def self.queue(name)
    channel.queue(name, durable: true)
  end
end

SMS_QUEUE      = RabbitMQ.queue("sms_queue")
WHATSAPP_QUEUE = RabbitMQ.queue("whatsapp_queue")
EMAIL_QUEUE    = RabbitMQ.queue("email_queue")
PUSH_QUEUE     = RabbitMQ.queue("push_queue")
