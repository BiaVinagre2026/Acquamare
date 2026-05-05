class CreateHomepageSections < ActiveRecord::Migration[7.2]
  def change
    create_table :homepage_sections do |t|
      t.string :key, null: false
      t.string :eyebrow
      t.string :title
      t.text :subtitle
      t.text :body
      t.string :primary_cta_label
      t.string :primary_cta_url
      t.string :secondary_cta_label
      t.string :secondary_cta_url
      t.string :image_url
      t.string :image_key
      t.integer :sort_order, null: false, default: 0
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :homepage_sections, :key, unique: true
    add_index :homepage_sections, %i[active sort_order]
  end
end
