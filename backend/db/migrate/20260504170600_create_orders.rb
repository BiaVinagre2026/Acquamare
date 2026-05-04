class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.references :customer, foreign_key: true
      t.references :cart, foreign_key: true
      t.string :number, null: false
      t.string :status, null: false, default: "pending"
      t.string :payment_status, null: false, default: "waiting"
      t.integer :subtotal_cents, null: false, default: 0
      t.integer :shipping_cents, null: false, default: 0
      t.integer :discount_cents, null: false, default: 0
      t.integer :total_cents, null: false, default: 0
      t.jsonb :customer_snapshot, null: false, default: {}
      t.jsonb :shipping_address, null: false, default: {}

      t.timestamps
    end

    add_index :orders, :number, unique: true
    add_index :orders, :status
    add_index :orders, :payment_status
  end
end
