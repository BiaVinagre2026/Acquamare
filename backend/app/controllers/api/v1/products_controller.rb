module Api
  module V1
    class ProductsController < ApplicationController
      def index
        products = Product.active.includes(:category, :product_variants).order(featured: :desc, name: :asc)
        products = products.featured if ActiveModel::Type::Boolean.new.cast(params[:featured])
        products = products.joins(:category).where(categories: { slug: params[:category] }) if params[:category].present?
        products = products.where("products.name ILIKE ?", "%#{params[:q]}%") if params[:q].present?

        render json: { data: products.map { |product| ProductSerializer.render(product) } }
      end

      def show
        product = Product.active.includes(:category, :product_variants).find_by!(slug: params[:id])
        render json: { data: ProductSerializer.render(product) }
      end
    end
  end
end
