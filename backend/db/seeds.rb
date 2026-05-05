homepage_sections = [
  {
    key: "hero",
    eyebrow: "ALTO VERÃO 26 · COLEÇÃO AQUAMARINA",
    title: "O mar que veste quem somos.",
    subtitle: "Moda praia feita por mulheres, para mulheres. Caimentos pensados para corpos reais, estampas que trazem o Brasil no tecido, peças que resistem a trinta verões de memórias.",
    primary_cta_label: "Explorar coleção →",
    primary_cta_url: "#colecao",
    secondary_cta_label: "Falar com uma consultora",
    secondary_cta_url: "https://wa.me/5500000000000",
    image_url: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1800&q=85&auto=format&fit=crop",
    image_key: "hero-bg",
    sort_order: 1,
    active: true
  }
]

homepage_sections.each do |item|
  HomepageSection.find_or_initialize_by(key: item[:key]).tap do |section|
    section.assign_attributes(item)
    section.save!
  end
end

categories = [
  {
    name: "Biquínis",
    slug: "biquinis",
    anchor: "biquinis",
    image_key: "cat-img-biquinis",
    display_count: "42 peças",
    sort_order: 1
  },
  {
    name: "Maiôs",
    display_name: "Maiôs & Bodies",
    slug: "maios",
    anchor: "maios",
    image_key: "cat-img-maios",
    display_count: "28 peças",
    sort_order: 2
  },
  {
    name: "Saídas",
    display_name: "Saídas & Vestidos",
    slug: "saidas",
    anchor: "saidas",
    image_key: "cat-img-saidas",
    display_count: "34 peças",
    sort_order: 3
  },
  {
    name: "Acessórios",
    slug: "acessorios",
    anchor: "acessorios",
    image_key: "cat-img-acess",
    display_count: "19 peças",
    sort_order: 4
  }
]

categories.each do |item|
  Category.find_or_initialize_by(slug: item[:slug]).tap do |category|
    category.assign_attributes(
      name: item[:name],
      display_name: item[:display_name] || item[:name],
      anchor: item[:anchor],
      image_key: item[:image_key],
      display_count: item[:display_count],
      sort_order: item[:sort_order],
      description: "Linha Acquamare: #{item[:name].downcase}.",
      active: true
    )
    category.save!
  end
end

catalog = [
  {
    name: "Biquíni Atlântida",
    slug: "biquini-atlantida",
    category: "Biquínis",
    price_cents: 39_800,
    badge: "Novo",
    image_key: "prod-img-1",
    sort_order: 1,
    swatches: ["#0E2A3A", "#C25A3C", "#F4EBD9"],
    description: "Biquíni de modelagem elegante para dias de sol, inspirado no azul profundo do Atlântico."
  },
  {
    name: "Maiô Ilhabela",
    slug: "maio-ilhabela",
    category: "Maiôs",
    price_cents: 52_000,
    image_key: "prod-img-2",
    sort_order: 2,
    swatches: ["#9EC5C0", "#D8C4A4"],
    description: "Maiô de presença leve, com acabamento confortável para praia, piscina e resort."
  },
  {
    name: "Saída Chemisier Búzios",
    slug: "saida-chemisier-buzios",
    category: "Saídas",
    price_cents: 62_000,
    badge: "Best seller",
    image_key: "prod-img-3",
    sort_order: 3,
    swatches: ["#F4EBD9", "#B89762"],
    description: "Saída chemisier versátil para sobrepor ao beachwear com naturalidade."
  },
  {
    name: "Biquíni Recife",
    slug: "biquini-recife",
    category: "Biquínis",
    price_cents: 42_800,
    image_key: "prod-img-4",
    sort_order: 4,
    swatches: ["#C25A3C", "#0E2A3A"],
    description: "Biquíni com cor vibrante e desenho pensado para o verão brasileiro."
  },
  {
    name: "Biquíni Noronha",
    slug: "biquini-noronha",
    category: "Biquínis",
    price_cents: 37_800,
    image_key: "prod-img-5",
    sort_order: 5,
    swatches: ["#9EC5C0", "#F4EBD9"],
    description: "Peça delicada com paleta suave, feita para combinar com dias claros."
  },
  {
    name: "Maiô Copacabana",
    slug: "maio-copacabana",
    category: "Maiôs",
    price_cents: 56_000,
    badge: "Novo",
    image_key: "prod-img-6",
    sort_order: 6,
    swatches: ["#0E2A3A"],
    description: "Maiô clássico com recorte limpo e acabamento de alta durabilidade."
  },
  {
    name: "Kaftan Trancoso",
    slug: "kaftan-trancoso",
    category: "Saídas",
    price_cents: 69_000,
    image_key: "prod-img-7",
    sort_order: 7,
    swatches: ["#F4EBD9", "#B89762", "#C25A3C"],
    description: "Kaftan amplo para uma composição sofisticada depois da praia."
  },
  {
    name: "Biquíni Jericoacoara",
    slug: "biquini-jericoacoara",
    category: "Biquínis",
    price_cents: 41_800,
    badge: "Best seller",
    image_key: "prod-img-8",
    sort_order: 8,
    swatches: ["#D8C4A4", "#9EC5C0"],
    description: "Biquíni leve e confortável, com tons naturais inspirados no litoral."
  },
  {
    name: "Chapéu Maré",
    slug: "chapeu-mare",
    category: "Acessórios",
    price_cents: 26_000,
    badge: "Novo",
    image_key: "prod-img-9",
    sort_order: 9,
    sizes: ["U"],
    swatches: ["#F4EBD9", "#B89762"],
    description: "Chapéu de praia com aba ampla para compor looks de verão com proteção e elegância."
  }
]

catalog.each do |item|
  category = Category.find_by!(slug: item[:category].parameterize)

  product = Product.find_or_initialize_by(slug: item[:slug])
  product.assign_attributes(
    category:,
    name: item[:name],
    description: item[:description],
    price_cents: item[:price_cents],
    badge: item[:badge],
    image_key: item[:image_key],
    sort_order: item[:sort_order],
    swatches: item[:swatches],
    images: ["/products/#{item[:slug]}.jpg"],
    featured: true,
    active: true
  )
  product.save!

  (item[:sizes] || %w[P M G]).each do |size|
    ProductVariant.find_or_create_by!(sku: "ACQ-#{item[:slug].upcase.gsub('-', '-')}-#{size}") do |variant|
      variant.product = product
      variant.size = size
      variant.color = item[:swatches].first
      variant.stock = 12
      variant.price_delta_cents = 0
      variant.active = true
    end
  end
end

admin = AdminUser.find_or_initialize_by(email: ENV.fetch("ADMIN_EMAIL", "admin@acquamare.local"))
admin.name = ENV.fetch("ADMIN_NAME", "Admin Acquamare")
admin.status = "active"
admin.password = ENV.fetch("ADMIN_PASSWORD", "admin12345") if admin.new_record? || ENV["ADMIN_PASSWORD"].present?
admin.save!
