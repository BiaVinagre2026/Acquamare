class EnrichCategoriesForStorefront < ActiveRecord::Migration[7.2]
  def change
    add_column :categories, :display_name, :string
    add_column :categories, :anchor, :string
    add_column :categories, :image_key, :string
    add_column :categories, :display_count, :string
    add_column :categories, :sort_order, :integer, null: false, default: 0
    add_column :categories, :active, :boolean, null: false, default: true

    add_index :categories, :anchor, unique: true
    add_index :categories, %i[active sort_order]
  end
end
