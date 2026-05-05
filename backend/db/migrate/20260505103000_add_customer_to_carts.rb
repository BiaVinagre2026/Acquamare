class AddCustomerToCarts < ActiveRecord::Migration[7.2]
  def change
    add_reference :carts, :customer, foreign_key: true
    add_index :carts, [:customer_id, :status, :updated_at]
  end
end
