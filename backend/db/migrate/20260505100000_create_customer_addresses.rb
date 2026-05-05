class CreateCustomerAddresses < ActiveRecord::Migration[7.2]
  def change
    create_table :customer_addresses do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :label
      t.string :recipient_name, null: false
      t.string :phone
      t.string :zip_code, null: false
      t.string :street, null: false
      t.string :number, null: false
      t.string :complement
      t.string :neighborhood, null: false
      t.string :city, null: false
      t.string :state, null: false
      t.string :country, null: false, default: "Brasil"
      t.boolean :default_address, null: false, default: false

      t.timestamps
    end

    add_index :customer_addresses, [:customer_id, :default_address]
  end
end
