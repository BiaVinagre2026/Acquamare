# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2026_05_05_133000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "admin_users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "status", default: "active", null: false
    t.datetime "last_login_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["status"], name: "index_admin_users_on_status"
  end

  create_table "cart_items", force: :cascade do |t|
    t.bigint "cart_id", null: false
    t.bigint "product_variant_id", null: false
    t.integer "quantity", default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id", "product_variant_id"], name: "index_cart_items_on_cart_id_and_product_variant_id", unique: true
    t.index ["cart_id"], name: "index_cart_items_on_cart_id"
    t.index ["product_variant_id"], name: "index_cart_items_on_product_variant_id"
  end

  create_table "carts", force: :cascade do |t|
    t.string "token", null: false
    t.string "status", default: "open", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "customer_id"
    t.index ["customer_id", "status", "updated_at"], name: "index_carts_on_customer_id_and_status_and_updated_at"
    t.index ["customer_id"], name: "index_carts_on_customer_id"
    t.index ["status"], name: "index_carts_on_status"
    t.index ["token"], name: "index_carts_on_token", unique: true
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "display_name"
    t.string "anchor"
    t.string "image_key"
    t.string "display_count"
    t.integer "sort_order", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.index ["active", "sort_order"], name: "index_categories_on_active_and_sort_order"
    t.index ["anchor"], name: "index_categories_on_anchor", unique: true
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "customer_addresses", force: :cascade do |t|
    t.bigint "customer_id", null: false
    t.string "label"
    t.string "recipient_name", null: false
    t.string "phone"
    t.string "zip_code", null: false
    t.string "street", null: false
    t.string "number", null: false
    t.string "complement"
    t.string "neighborhood", null: false
    t.string "city", null: false
    t.string "state", null: false
    t.string "country", default: "Brasil", null: false
    t.boolean "default_address", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "default_address"], name: "index_customer_addresses_on_customer_id_and_default_address"
    t.index ["customer_id"], name: "index_customer_addresses_on_customer_id"
  end

  create_table "customers", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "phone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "password_digest"
    t.string "status", default: "active", null: false
    t.datetime "email_verified_at"
    t.datetime "last_login_at"
    t.index ["email"], name: "index_customers_on_email", unique: true
    t.index ["status"], name: "index_customers_on_status"
  end

  create_table "homepage_sections", force: :cascade do |t|
    t.string "key", null: false
    t.string "eyebrow"
    t.string "title"
    t.text "subtitle"
    t.text "body"
    t.string "primary_cta_label"
    t.string "primary_cta_url"
    t.string "secondary_cta_label"
    t.string "secondary_cta_url"
    t.string "image_url"
    t.string "image_key"
    t.integer "sort_order", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["active", "sort_order"], name: "index_homepage_sections_on_active_and_sort_order"
    t.index ["key"], name: "index_homepage_sections_on_key", unique: true
  end

  create_table "order_items", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "product_id"
    t.bigint "product_variant_id"
    t.string "name", null: false
    t.string "sku", null: false
    t.integer "quantity", null: false
    t.integer "unit_price_cents", null: false
    t.integer "subtotal_cents", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["product_id"], name: "index_order_items_on_product_id"
    t.index ["product_variant_id"], name: "index_order_items_on_product_variant_id"
  end

  create_table "orders", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "cart_id"
    t.string "number", null: false
    t.string "status", default: "pending", null: false
    t.string "payment_status", default: "waiting", null: false
    t.integer "subtotal_cents", default: 0, null: false
    t.integer "shipping_cents", default: 0, null: false
    t.integer "discount_cents", default: 0, null: false
    t.integer "total_cents", default: 0, null: false
    t.jsonb "customer_snapshot", default: {}, null: false
    t.jsonb "shipping_address", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "payment_method", default: "whatsapp", null: false
    t.index ["cart_id"], name: "index_orders_on_cart_id"
    t.index ["customer_id"], name: "index_orders_on_customer_id"
    t.index ["number"], name: "index_orders_on_number", unique: true
    t.index ["payment_method"], name: "index_orders_on_payment_method"
    t.index ["payment_status"], name: "index_orders_on_payment_status"
    t.index ["status"], name: "index_orders_on_status"
  end

  create_table "product_variants", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.string "sku", null: false
    t.string "size"
    t.string "color"
    t.integer "stock", default: 0, null: false
    t.integer "price_delta_cents", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_product_variants_on_active"
    t.index ["product_id"], name: "index_product_variants_on_product_id"
    t.index ["sku"], name: "index_product_variants_on_sku", unique: true
  end

  create_table "products", force: :cascade do |t|
    t.bigint "category_id"
    t.string "name", null: false
    t.string "slug", null: false
    t.text "description"
    t.integer "price_cents", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.boolean "featured", default: false, null: false
    t.string "badge"
    t.jsonb "images", default: [], null: false
    t.jsonb "swatches", default: [], null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "image_key"
    t.integer "sort_order", default: 0, null: false
    t.index ["active", "featured", "sort_order"], name: "index_products_on_active_and_featured_and_sort_order"
    t.index ["active"], name: "index_products_on_active"
    t.index ["category_id"], name: "index_products_on_category_id"
    t.index ["featured"], name: "index_products_on_featured"
    t.index ["slug"], name: "index_products_on_slug", unique: true
  end

  add_foreign_key "cart_items", "carts"
  add_foreign_key "cart_items", "product_variants"
  add_foreign_key "carts", "customers"
  add_foreign_key "customer_addresses", "customers"
  add_foreign_key "order_items", "orders"
  add_foreign_key "order_items", "product_variants"
  add_foreign_key "order_items", "products"
  add_foreign_key "orders", "carts"
  add_foreign_key "orders", "customers"
  add_foreign_key "product_variants", "products"
  add_foreign_key "products", "categories"
end
