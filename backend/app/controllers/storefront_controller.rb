class StorefrontController < ActionController::API
  def show
    path = Rails.root.join("..", "acquamare-site.html")

    if File.exist?(path)
      render html: File.read(path).html_safe
    else
      render plain: "Arquivo acquamare-site.html não encontrado.", status: :not_found
    end
  end
end
