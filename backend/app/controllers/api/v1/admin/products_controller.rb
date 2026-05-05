module Api
  module V1
    module Admin
      class ProductsController < ApplicationController
        before_action :require_admin!
        before_action :set_product, only: :update

        def index
          products = Product.includes(:category, :product_variants).storefront_order
          products = products.joins(:category).where(categories: { slug: params[:category] }) if params[:category].present?
          products = products.where("products.name ILIKE ?", "%#{params[:q]}%") if params[:q].present?

          render json: { data: products.map { |product| ProductSerializer.render(product) } }
        end

        def update
          ActiveRecord::Base.transaction do
            @product.update!(product_params)
            update_variants!
          end

          render json: { data: ProductSerializer.render(@product.reload) }
        rescue ActiveRecord::RecordInvalid => error
          validation_error(error.record)
        end

        private

        def set_product
          @product = Product.includes(:product_variants, :category).find(params[:id])
        end

        def product_params
          params.require(:product).permit(
            :name,
            :description,
            :price_cents,
            :badge,
            :featured,
            :active,
            :sort_order
          )
        end

        def update_variants!
          Array(params[:variants]).each do |variant_payload|
            variant = @product.product_variants.find(variant_payload[:id])
            variant.update!(
              variant_payload.permit(:stock, :active, :price_delta_cents)
            )
          end
        end
      end
    end
  end
end
