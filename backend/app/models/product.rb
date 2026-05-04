class Product < ApplicationRecord
  belongs_to :category, optional: true
  has_many :product_variants, dependent: :destroy

  validates :name, :slug, :price_cents, presence: true
  validates :slug, uniqueness: true
  validates :price_cents, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :featured, -> { where(featured: true) }

  def price
    price_cents / 100.0
  end
end
