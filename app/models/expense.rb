class Expense < ApplicationRecord
  belongs_to :user

  enum :category, { food: 0, transportation: 1, shopping: 2, groceries: 3, rent: 4, mobile_recharge: 5, wifi_recharge: 6, other: 7 }

  CATEGORY_ICONS = {
    "food" => "🍔",
    "transportation" => "🚌",
    "shopping" => "🛍️",
    "groceries" => "🛒",
    "rent" => "🏠",
    "mobile_recharge" => "📱",
    "wifi_recharge" => "🌐",
    "other" => "📝"
  }.freeze

  validates :date, :amount, :category, presence: true
  validates :amount, numericality: { greater_than: 0 }

  def category_with_icon
    return "" unless category
    "#{CATEGORY_ICONS[category]} #{category.titleize}"
  end
end
