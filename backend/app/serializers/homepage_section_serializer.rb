class HomepageSectionSerializer
  def self.render(section)
    {
      id: section.id,
      key: section.key,
      eyebrow: section.eyebrow,
      title: section.title,
      subtitle: section.subtitle,
      body: section.body,
      primary_cta_label: section.primary_cta_label,
      primary_cta_url: section.primary_cta_url,
      secondary_cta_label: section.secondary_cta_label,
      secondary_cta_url: section.secondary_cta_url,
      image_url: section.image_url,
      image_key: section.image_key,
      sort_order: section.sort_order,
      active: section.active
    }
  end
end
