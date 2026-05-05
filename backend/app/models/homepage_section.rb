class HomepageSection < ApplicationRecord
  validates :key, presence: true, uniqueness: true
  validates :sort_order, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :storefront_order, -> { order(:sort_order, :key) }
end
