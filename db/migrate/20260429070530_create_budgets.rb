class CreateBudgets < ActiveRecord::Migration[8.1]
  def change
    create_table :budgets do |t|
      t.integer :year
      t.integer :month
      t.decimal :amount

      t.timestamps
    end
    add_index :budgets, [:year, :month], unique: true
  end
end
