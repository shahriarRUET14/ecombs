class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  has_many :notifications

  accepts_nested_attributes_for :order_items

  # Make sure the status column exists in your orders table
  # And use the _prefix option if you want to avoid method name conflicts
  enum status: {
    pending: 'pending',
    processing: 'processing',
    completed: 'completed',
    cancelled: 'cancelled'
  }, _prefix: true

  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true

  after_create :send_confirmation_email
  after_update :notify_status_change, if: :saved_change_to_status?

  private

  def send_confirmation_email
    OrderNotificationJob.perform_later(id, :confirmation)
  end

  def notify_status_change
    OrderNotificationJob.perform_later(id, :status_update)
  end
end