class ProductVariant < ApplicationRecord
  belongs_to :product
  has_many :cart_items, dependent: :restrict_with_error

  validates :sku, presence: true, uniqueness: true
  validates :stock, numericality: { greater_than_or_equal_to: 0 }
  validates :price_delta_cents, numericality: true

  scope :active, -> { where(active: true) }

  def price_cents
    product.price_cents + price_delta_cents
  end
end
