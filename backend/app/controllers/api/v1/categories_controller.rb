module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        categories = Category.active.storefront_order
        render json: { data: categories.map { |category| CategorySerializer.render(category) } }
      end

      def show
        category = Category.find_by!(slug: params[:id])
        render json: { data: CategorySerializer.render(category) }
      end
    end
  end
end
