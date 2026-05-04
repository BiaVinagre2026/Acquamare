class CreateCarts < ActiveRecord::Migration[7.2]
  def change
    create_table :carts do |t|
      t.string :token, null: false
      t.string :status, null: false, default: "open"

      t.timestamps
    end

    add_index :carts, :token, unique: true
    add_index :carts, :status
  end
end
