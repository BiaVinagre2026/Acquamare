class AddStorefrontFieldsToProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :image_key, :string
    add_column :products, :sort_order, :integer, null: false, default: 0

    add_index :products, %i[active featured sort_order]
  end
end
