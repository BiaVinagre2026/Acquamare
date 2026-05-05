class CreateAdminUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :admin_users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :status, null: false, default: "active"
      t.datetime :last_login_at

      t.timestamps
    end

    add_index :admin_users, :email, unique: true
    add_index :admin_users, :status
  end
end
