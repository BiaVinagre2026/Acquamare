class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product_variant

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validate :variant_must_have_stock

  delegate :product, to: :product_variant

  def unit_price_cents
    product_variant.price_cents
  end

  def subtotal_cents
    unit_price_cents * quantity
  end

  private

  def variant_must_have_stock
    return if product_variant.blank?

    errors.add(:quantity, "excede o estoque disponível") if quantity.to_i > product_variant.stock
  end
end
