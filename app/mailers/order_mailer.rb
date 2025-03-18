class OrderMailer < ApplicationMailer
  def order_confirmation
    @order = params[:order]
    @user = @order.user
    
    mail(
      to: @user.email,
      subject: "Order Confirmation - Order ##{@order.id}"
    )
  end

  def order_status_update
    @order = params[:order]
    @user = @order.user
    
    mail(
      to: @user.email,
      subject: "Order Status Updated - Order ##{@order.id}"
    )
  end
end 