require 'rails_helper'

RSpec.describe Order, type: :model do
  describe 'associations' do
    it { should belong_to(:user) }
    it { should have_many(:order_items).dependent(:destroy) }
    it { should have_many(:products).through(:order_items) }
  end

  describe 'validations' do
    it { should validate_presence_of(:status) }
    it { should validate_presence_of(:total_amount) }
    it { should validate_numericality_of(:total_amount).is_greater_than_or_equal_to(0) }
  end

  describe 'callbacks' do
    let(:order) { create(:order) }

    it 'enqueues confirmation email after creation' do
      expect {
        order
      }.to have_enqueued_job(OrderNotificationJob)
        .with(order.id, :confirmation)
    end

    it 'enqueues status update email after status change' do
      expect {
        order.update(status: 'completed')
      }.to have_enqueued_job(OrderNotificationJob)
        .with(order.id, :status_update)
    end
  end
end 