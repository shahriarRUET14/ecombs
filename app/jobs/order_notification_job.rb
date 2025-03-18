class OrderNotificationJob < ApplicationJob
  queue_as :default

  def perform(order_id, notification_type)
    order = Order.find(order_id)
    
    case notification_type
    when :confirmation
      OrderMailer.with(order: order).order_confirmation.deliver_now
    when :status_update
      OrderMailer.with(order: order).order_status_update.deliver_now
    end
  end
end 