class CategorySerializer
  def self.render(category)
    {
      id: category.id,
      name: category.name,
      display_name: category.storefront_name,
      slug: category.slug,
      anchor: category.anchor,
      description: category.description,
      image_key: category.image_key,
      display_count: category.display_count,
      sort_order: category.sort_order,
      active: category.active
    }
  end
end
