class CreateRestaurants < ActiveRecord::Migration[8.1]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.integer :capacity
      t.string :city
      t.string :category
      t.boolean :open, default: true

      t.timestamps
    end
  end
end
