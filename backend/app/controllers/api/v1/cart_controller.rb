module Api
  module V1
    class CartController < ApplicationController
      before_action :set_cart, only: :show

      def create
        cart = current_customer ? current_customer.carts.create! : Cart.create!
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
        @cart = if token.present?
                  Cart.open.find_by!(token:)
                elsif current_customer
                  current_customer.carts.open.order(updated_at: :desc).first || current_customer.carts.create!
                else
                  Cart.create!
                end

        if current_customer && @cart.customer_id.nil?
          @cart.update!(customer: current_customer)
        elsif current_customer && @cart.customer_id != current_customer.id
          return render json: { error: "Carrinho pertence a outro cliente" }, status: :forbidden
        end

        response.set_header("X-Cart-Token", @cart.token)
      end
    end
  end
end
