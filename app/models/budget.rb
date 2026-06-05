class Budget < ApplicationRecord
  belongs_to :user

  validates :year, :month, :amount, presence: true
  validates :amount, numericality: { greater_than_or_equal_to: 0 }
  validates :month, uniqueness: { scope: [:year, :user_id], message: "already has a budget for this year" }
end
