module Api
  module V1
    class CartController < ApplicationController
      before_action :set_cart, only: :show

      def create
        cart = Cart.create!
        response.set_header("X-Cart-Token", cart.token)
        render json: { data: CartSerializer.render(cart) }, status: :created
      end

      def show
        response.set_header("X-Cart-Token", @cart.token)
        render json: { data: CartSerializer.render(@cart) }
      end

      private

      def set_cart
        token = request.headers["X-Cart-Token"].presence || params[:token].presence
        @cart = token.present? ? Cart.open.find_by!(token:) : Cart.create!
      end
    end
  end
end
