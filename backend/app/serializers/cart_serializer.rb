class CartSerializer
  def self.render(cart)
    {
      id: cart.id,
      token: cart.token,
      status: cart.status,
      customer_id: cart.customer_id,
      total_items: cart.total_items,
      subtotal_cents: cart.subtotal_cents,
      items: cart.cart_items.includes(product_variant: :product).map { |item| item_payload(item) }
    }
  end

  def self.item_payload(item)
    variant = item.product_variant
    product = variant.product

    {
      id: item.id,
      quantity: item.quantity,
      unit_price_cents: item.unit_price_cents,
      subtotal_cents: item.subtotal_cents,
      product: {
        id: product.id,
        name: product.name,
        slug: product.slug,
        image: Array(product.images).first
      },
      variant: {
        id: variant.id,
        sku: variant.sku,
        size: variant.size,
        color: variant.color,
        stock: variant.stock
      }
    }
  end
end
