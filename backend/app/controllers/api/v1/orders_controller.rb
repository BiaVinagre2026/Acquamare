module Api
  module V1
    class OrdersController < ApplicationController
      before_action :set_cart, only: :create

      def create
        if @cart.cart_items.empty?
          return render json: { error: "Carrinho vazio" }, status: :unprocessable_entity
        end

        order = nil

        ActiveRecord::Base.transaction do
          customer_attrs = customer_params
          customer = Customer.find_or_initialize_by(email: customer_attrs[:email].to_s.downcase)
          customer.assign_attributes(customer_attrs.merge(email: customer_attrs[:email].to_s.downcase))
          customer.save!

          subtotal_cents = @cart.subtotal_cents
          shipping_cents = params.fetch(:shipping_cents, 0).to_i
          discount_cents = params.fetch(:discount_cents, 0).to_i
          total_cents = [subtotal_cents + shipping_cents - discount_cents, 0].max

          order = Order.create!(
            cart: @cart,
            customer:,
            customer_snapshot: customer_params.to_h,
            shipping_address: params.require(:shipping_address).permit!.to_h,
            subtotal_cents:,
            shipping_cents:,
            discount_cents:,
            total_cents:
          )

          @cart.cart_items.includes(product_variant: :product).each do |cart_item|
            variant = ProductVariant.lock.find(cart_item.product_variant_id)
            if cart_item.quantity > variant.stock
              cart_item.errors.add(:quantity, "excede o estoque disponível")
              raise ActiveRecord::RecordInvalid.new(cart_item)
            end

            variant.update!(stock: variant.stock - cart_item.quantity)
            product = variant.product
            order.order_items.create!(
              product:,
              product_variant: variant,
              name: product.name,
              sku: variant.sku,
              quantity: cart_item.quantity,
              unit_price_cents: cart_item.unit_price_cents,
              subtotal_cents: cart_item.subtotal_cents
            )
          end

          @cart.converted!
        end

        render json: { data: OrderSerializer.render(order.reload) }, status: :created
      rescue ActiveRecord::RecordInvalid => error
        render json: { error: "Não foi possível fechar o pedido", details: error.record.errors.full_messages }, status: :unprocessable_entity
      end

      def show
        order = Order.includes(:order_items).find_by!(number: params[:id])
        render json: { data: OrderSerializer.render(order) }
      end

      private

      def set_cart
        token = request.headers["X-Cart-Token"].presence || params[:token].presence
        @cart = Cart.open.find_by!(token:)
      end

      def customer_params
        params.require(:customer).permit(:name, :email, :phone)
      end
    end
  end
end
