class OrderSerializer
  def self.render(order)
    {
      id: order.id,
      number: order.number,
      status: order.status,
      payment_method: order.payment_method,
      payment_status: order.payment_status,
      subtotal_cents: order.subtotal_cents,
      shipping_cents: order.shipping_cents,
      discount_cents: order.discount_cents,
      total_cents: order.total_cents,
      customer: order.customer_snapshot,
      shipping_address: order.shipping_address,
      items: order.order_items.map { |item| item_payload(item) },
      created_at: order.created_at
    }
  end

  def self.item_payload(item)
    {
      id: item.id,
      name: item.name,
      sku: item.sku,
      quantity: item.quantity,
      unit_price_cents: item.unit_price_cents,
      subtotal_cents: item.subtotal_cents
    }
  end
end
