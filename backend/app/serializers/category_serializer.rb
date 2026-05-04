class CategorySerializer
  def self.render(category)
    {
      id: category.id,
      name: category.name,
      slug: category.slug,
      description: category.description
    }
  end
end
