class AddAuthenticationFieldsToCustomers < ActiveRecord::Migration[7.2]
  def change
    add_column :customers, :password_digest, :string
    add_column :customers, :status, :string, null: false, default: "active"
    add_column :customers, :email_verified_at, :datetime
    add_column :customers, :last_login_at, :datetime

    add_index :customers, :status
  end
end
