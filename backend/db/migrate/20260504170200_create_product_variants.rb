class CreateProductVariants < ActiveRecord::Migration[7.2]
  def change
    create_table :product_variants do |t|
      t.references :product, null: false, foreign_key: true
      t.string :sku, null: false
      t.string :size
      t.string :color
      t.integer :stock, null: false, default: 0
      t.integer :price_delta_cents, null: false, default: 0
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :product_variants, :sku, unique: true
    add_index :product_variants, :active
  end
end
