class CustomerAddress < ApplicationRecord
  belongs_to :customer

  validates :recipient_name, :zip_code, :street, :number, :neighborhood, :city, :state, :country, presence: true
  validates :state, length: { is: 2 }

  before_validation :normalize_fields
  before_save :clear_other_default_addresses, if: :default_address?

  scope :ordered, -> { order(default_address: :desc, created_at: :desc) }

  private

  def normalize_fields
    self.zip_code = zip_code.to_s.gsub(/\D/, "")
    self.state = state.to_s.strip.upcase
    self.country = country.presence || "Brasil"
    self.recipient_name = recipient_name.to_s.strip
    self.phone = phone.to_s.strip.presence
    self.street = street.to_s.strip
    self.number = number.to_s.strip
    self.complement = complement.to_s.strip.presence
    self.neighborhood = neighborhood.to_s.strip
    self.city = city.to_s.strip
    self.label = label.to_s.strip.presence
  end

  def clear_other_default_addresses
    customer.customer_addresses.where.not(id: id).update_all(default_address: false)
  end
end
