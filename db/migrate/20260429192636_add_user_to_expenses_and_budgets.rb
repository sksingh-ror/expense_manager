class AddUserToExpensesAndBudgets < ActiveRecord::Migration[8.1]
  def change
    add_reference :expenses, :user, null: false, foreign_key: true
    add_reference :budgets, :user, null: false, foreign_key: true
  end
end
