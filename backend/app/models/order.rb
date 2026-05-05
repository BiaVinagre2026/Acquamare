class Order < ApplicationRecord
  belongs_to :customer, optional: true
  belongs_to :cart, optional: true
  has_many :order_items, dependent: :destroy

  enum :status, {
    pending: "pending",
    paid: "paid",
    preparing: "preparing",
    shipped: "shipped",
    delivered: "delivered",
    canceled: "canceled"
  }, default: "pending"

  enum :payment_status, {
    waiting: "waiting",
    authorized: "authorized",
    captured: "captured",
    refused: "refused",
    refunded: "refunded"
  }, default: "waiting"

  enum :payment_method, {
    pix: "pix",
    cartao: "cartao",
    whatsapp: "whatsapp"
  }, default: "whatsapp"

  validates :number, presence: true, uniqueness: true
  validates :subtotal_cents, :shipping_cents, :discount_cents, :total_cents,
            numericality: { greater_than_or_equal_to: 0 }

  before_validation :ensure_number, on: :create

  private

  def ensure_number
    self.number ||= "ACQ-#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(3).upcase}"
  end
end
