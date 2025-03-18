class User < ApplicationRecord
  # Include default devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  rolify

  # Associations
  has_many :orders
  has_many :notifications

  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  before_create :set_default_role

  private

  def set_default_role
    add_role(:user) if roles.blank?
  end

  # Use rolify's approach for querying admins
  # scope :admins, -> { Role.find_by(name: 'admin').users }
end