catalog = [
  {
    name: "Biquíni Atlântida",
    slug: "biquini-atlantida",
    category: "Biquínis",
    price_cents: 39_800,
    badge: "Novo",
    swatches: ["#0E2A3A", "#C25A3C", "#F4EBD9"],
    description: "Biquíni de modelagem elegante para dias de sol, inspirado no azul profundo do Atlântico."
  },
  {
    name: "Maiô Ilhabela",
    slug: "maio-ilhabela",
    category: "Maiôs",
    price_cents: 52_000,
    swatches: ["#9EC5C0", "#D8C4A4"],
    description: "Maiô de presença leve, com acabamento confortável para praia, piscina e resort."
  },
  {
    name: "Saída Chemisier Búzios",
    slug: "saida-chemisier-buzios",
    category: "Saídas",
    price_cents: 62_000,
    badge: "Best seller",
    swatches: ["#F4EBD9", "#B89762"],
    description: "Saída chemisier versátil para sobrepor ao beachwear com naturalidade."
  },
  {
    name: "Biquíni Recife",
    slug: "biquini-recife",
    category: "Biquínis",
    price_cents: 42_800,
    swatches: ["#C25A3C", "#0E2A3A"],
    description: "Biquíni com cor vibrante e desenho pensado para o verão brasileiro."
  },
  {
    name: "Biquíni Noronha",
    slug: "biquini-noronha",
    category: "Biquínis",
    price_cents: 37_800,
    swatches: ["#9EC5C0", "#F4EBD9"],
    description: "Peça delicada com paleta suave, feita para combinar com dias claros."
  },
  {
    name: "Maiô Copacabana",
    slug: "maio-copacabana",
    category: "Maiôs",
    price_cents: 56_000,
    badge: "Novo",
    swatches: ["#0E2A3A"],
    description: "Maiô clássico com recorte limpo e acabamento de alta durabilidade."
  },
  {
    name: "Kaftan Trancoso",
    slug: "kaftan-trancoso",
    category: "Saídas",
    price_cents: 69_000,
    swatches: ["#F4EBD9", "#B89762", "#C25A3C"],
    description: "Kaftan amplo para uma composição sofisticada depois da praia."
  },
  {
    name: "Biquíni Jericoacoara",
    slug: "biquini-jericoacoara",
    category: "Biquínis",
    price_cents: 41_800,
    badge: "Best seller",
    swatches: ["#D8C4A4", "#9EC5C0"],
    description: "Biquíni leve e confortável, com tons naturais inspirados no litoral."
  }
]

catalog.each do |item|
  category = Category.find_or_create_by!(slug: item[:category].parameterize) do |record|
    record.name = item[:category]
    record.description = "Linha Acquamare: #{item[:category].downcase}."
  end

  product = Product.find_or_initialize_by(slug: item[:slug])
  product.assign_attributes(
    category:,
    name: item[:name],
    description: item[:description],
    price_cents: item[:price_cents],
    badge: item[:badge],
    swatches: item[:swatches],
    images: ["/products/#{item[:slug]}.jpg"],
    featured: true,
    active: true
  )
  product.save!

  %w[P M G].each do |size|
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
