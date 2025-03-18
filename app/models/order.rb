class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items
  has_many :products, through: :order_items
  has_many :notifications

  # Make sure the status column exists in your orders table
  # And use the _prefix option if you want to avoid method name conflicts
  enum status: { placed: 0, confirmed: 1, in_progress: 2, delivered: 3 }, _prefix: true

  validates :total_price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true

  after_create :send_confirmation_email
  after_update :notify_status_change, if: :saved_change_to_status?

  private

  def send_confirmation_email
    OrderMailer.confirmation(self).deliver_later
  end

  def notify_status_change
    NotificationService.new(self).notify_status_change
  end
end