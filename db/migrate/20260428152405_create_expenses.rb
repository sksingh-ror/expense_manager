class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.date :date
      t.decimal :amount
      t.string :description
      t.integer :category

      t.timestamps
    end
  end
end
