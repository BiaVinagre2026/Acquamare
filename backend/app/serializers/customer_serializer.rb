class CustomerSerializer
  def self.render(customer)
    {
      id: customer.id,
      name: customer.name,
      email: customer.email,
      phone: customer.phone,
      status: customer.status,
      email_verified_at: customer.email_verified_at,
      last_login_at: customer.last_login_at,
      default_address: default_address(customer),
      created_at: customer.created_at
    }
  end

  def self.default_address(customer)
    address = customer.customer_addresses.find_by(default_address: true)
    return nil unless address

    CustomerAddressSerializer.render(address)
  end
end
