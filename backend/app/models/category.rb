class Category < ApplicationRecord
  has_many :products, dependent: :nullify

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true
  validates :anchor, uniqueness: true, allow_blank: true
  validates :sort_order, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :storefront_order, -> { order(:sort_order, :name) }

  def storefront_name
    display_name.presence || name
  end
end
