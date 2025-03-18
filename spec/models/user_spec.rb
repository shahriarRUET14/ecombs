require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'associations' do
    it { should have_many(:orders) }
    it { should have_many(:order_items).through(:orders) }
  end

  describe 'validations' do
    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email).case_insensitive }
    it { should validate_presence_of(:password) }
  end

  describe '.high_spending' do
    let!(:user1) { create(:user) }
    let!(:user2) { create(:user) }
    
    before do
      create(:order, user: user1, total_amount: 600, created_at: 2.months.ago)
      create(:order, user: user2, total_amount: 400, created_at: 2.months.ago)
    end

    it 'returns users who spent more than the specified amount' do
      expect(User.high_spending).to include(user1)
      expect(User.high_spending).not_to include(user2)
    end
  end
end 