class ProductSerializer
  def self.render(product)
    {
      id: product.id,
      name: product.name,
      slug: product.slug,
      description: product.description,
      price_cents: product.price_cents,
      price: product.price,
      featured: product.featured,
      badge: product.badge,
      image_key: product.image_key,
      sort_order: product.sort_order,
      images: product.images || [],
      swatches: product.swatches || [],
      active: product.active,
      category: product.category && CategorySerializer.render(product.category),
      variants: product.product_variants.active.map { |variant| variant_payload(variant) }
    }
  end

  def self.variant_payload(variant)
    {
      id: variant.id,
      sku: variant.sku,
      size: variant.size,
      color: variant.color,
      stock: variant.stock,
      price_cents: variant.price_cents,
      active: variant.active
    }
  end
end
