module Api
  module V1
    class CartItemsController < ApplicationController
      before_action :set_cart

      def create
        variant = ProductVariant.active.includes(:product).find(params.require(:variant_id))
        quantity = params.fetch(:quantity, 1).to_i
        item = @cart.cart_items.find_or_initialize_by(product_variant: variant)
        item.quantity = item.new_record? ? quantity : item.quantity.to_i + quantity

        if item.save
          render json: { data: CartSerializer.render(@cart.reload) }, status: :created
        else
          validation_error(item)
        end
      end

      def update
        item = @cart.cart_items.find(params[:id])
        item.quantity = params.require(:quantity).to_i

        if item.save
          render json: { data: CartSerializer.render(@cart.reload) }
        else
          validation_error(item)
        end
      end

      def destroy
        @cart.cart_items.find(params[:id]).destroy!
        render json: { data: CartSerializer.render(@cart.reload) }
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
