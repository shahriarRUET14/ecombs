class Product < ApplicationRecord
  has_many :order_items
  has_many :orders, through: :order_items
  
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # Add custom validation for price changes
  validate :validate_price_change
  validate :validate_stock_change

  private

  def validate_price_change
    if price_changed? && price_was.present? && price < price_was
      errors.add(:price, "cannot be reduced below the current price")
    end
  end

  def validate_stock_change
    if stock_changed? && stock_was.present? && stock < 0
      errors.add(:stock, "cannot be negative")
    end
  end
end 