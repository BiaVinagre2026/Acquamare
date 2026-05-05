class Customer < ApplicationRecord
  has_secure_password validations: false

  has_many :customer_addresses, dependent: :destroy
  has_many :carts, dependent: :nullify
  has_many :orders, dependent: :nullify

  validates :name, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, uniqueness: { case_sensitive: false }
  validates :password, length: { minimum: 8 }, allow_nil: true

  before_validation :normalize_email

  enum :status, {
    active: "active",
    blocked: "blocked"
  }, default: "active"

  private

  def normalize_email
    self.email = email.to_s.strip.downcase
  end
end
