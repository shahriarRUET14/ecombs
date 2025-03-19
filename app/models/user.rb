class User < ApplicationRecord
  # Include default devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  rolify

  # Associations
  has_many :orders
  has_many :order_items, through: :orders
  has_many :notifications

  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  before_create :set_default_role

  scope :high_spending, -> (amount = 500, months = 3) {
    joins(:orders)
      .where('orders.created_at >= ?', months.months.ago)
      .group('users.id')
      .having('SUM(orders.total_amount) > ?', amount)
  }

  private

  def set_default_role
    add_role(:customer) if roles.blank?
  end

  # Use rolify's approach for querying admins
  # scope :admins, -> { Role.find_by(name: 'admin').users }
end