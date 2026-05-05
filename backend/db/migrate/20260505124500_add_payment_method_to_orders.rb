class AddPaymentMethodToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :payment_method, :string, null: false, default: "whatsapp"
    add_index :orders, :payment_method
  end
end
