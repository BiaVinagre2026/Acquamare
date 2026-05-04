class Customer < ApplicationRecord
  has_many :orders, dependent: :nullify

  validates :name, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
