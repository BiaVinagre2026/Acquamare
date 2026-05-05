class CustomerAddressSerializer
  def self.render(address)
    {
      id: address.id,
      label: address.label,
      recipient_name: address.recipient_name,
      phone: address.phone,
      zip_code: address.zip_code,
      street: address.street,
      number: address.number,
      complement: address.complement,
      neighborhood: address.neighborhood,
      city: address.city,
      state: address.state,
      country: address.country,
      default_address: address.default_address,
      created_at: address.created_at,
      updated_at: address.updated_at
    }
  end
end
