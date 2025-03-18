class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
  
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  validate :product_stock_available
  
  private
  
  def product_stock_available
    return unless product && quantity
    
    if quantity > product.stock
      errors.add(:quantity, "exceeds available stock")
    end
  end
end 