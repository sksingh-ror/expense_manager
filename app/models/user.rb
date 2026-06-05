class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :expenses, dependent: :destroy
  has_many :budgets, dependent: :destroy

  validates :name, presence: true
  validates :phone_number, presence: true, uniqueness: true, length: { is: 10 }, numericality: { only_integer: true }

  validates :email_address, presence: true, uniqueness: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
