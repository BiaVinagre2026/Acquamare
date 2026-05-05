class Cart < ApplicationRecord
  belongs_to :customer, optional: true
  has_many :cart_items, dependent: :destroy

  enum :status, { open: "open", converted: "converted", abandoned: "abandoned" }, default: "open"

  before_validation :ensure_token, on: :create

  validates :token, presence: true, uniqueness: true

  def subtotal_cents
    cart_items.includes(product_variant: :product).sum(&:subtotal_cents)
  end

  def total_items
    cart_items.sum(:quantity)
  end

  private

  def ensure_token
    self.token ||= SecureRandom.urlsafe_base64(24)
  end
end
