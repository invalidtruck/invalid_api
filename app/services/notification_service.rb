class NotificationService
  def self.send_sms(to:, body:)
    SMS_QUEUE.publish({ to: to, body: body }.to_json, persistent: true)
  end
  def self.send_whatsapp(to:, body:)
    WHATSAPP_QUEUE.publish({ to: to, body: body }.to_json, persistent: true)
  end
  def self.send_email(to:, subject:, body:)
    EMAIL_QUEUE.publish({ to: to, subject: subject, body: body }.to_json, persistent: true)
  end
  def self.send_push_notification(to:, title:, body:)
    PUSH_QUEUE.publish({ to: to, title: title, body: body }.to_json, persistent: true)
  end
end
