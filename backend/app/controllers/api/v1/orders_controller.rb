module Api
  module V1
    class OrdersController < ApplicationController
      before_action :require_customer!
      before_action :set_cart, only: :create
      before_action :set_address, only: :create

      def index
        orders = current_customer.orders.includes(:order_items).order(created_at: :desc)
        render json: { data: orders.map { |order| OrderSerializer.render(order) } }
      end

      def create
        if @cart.cart_items.empty?
          return render json: { error: "Carrinho vazio" }, status: :unprocessable_entity
        end

        order = nil

        ActiveRecord::Base.transaction do
          subtotal_cents = @cart.subtotal_cents
          shipping_cents = params.fetch(:shipping_cents, 0).to_i
          discount_cents = params.fetch(:discount_cents, 0).to_i
          total_cents = [subtotal_cents + shipping_cents - discount_cents, 0].max

          order = Order.create!(
            cart: @cart,
            customer: current_customer,
            customer_snapshot: customer_snapshot,
            shipping_address: address_snapshot(@address),
            payment_method: payment_method,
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
        order = current_customer.orders.includes(:order_items).find_by!(number: params[:id])
        render json: { data: OrderSerializer.render(order) }
      end

      private

      def set_cart
        token = request.headers["X-Cart-Token"].presence || params[:token].presence
        @cart = Cart.open.find_by!(token:)

        if @cart.customer_id.nil?
          @cart.update!(customer: current_customer)
        elsif @cart.customer_id != current_customer.id
          render json: { error: "Carrinho pertence a outro cliente" }, status: :forbidden
        end
      end

      def set_address
        @address = current_customer.customer_addresses.find(params.require(:address_id))
      end

      def payment_method
        method = params[:payment_method].presence || "whatsapp"
        return method if Order.payment_methods.key?(method)

        raise ActionController::BadRequest, "Forma de pagamento inválida"
      end

      def customer_snapshot
        {
          id: current_customer.id,
          name: current_customer.name,
          email: current_customer.email,
          phone: current_customer.phone
        }
      end

      def address_snapshot(address)
        CustomerAddressSerializer.render(address).slice(
          :id,
          :label,
          :recipient_name,
          :phone,
          :zip_code,
          :street,
          :number,
          :complement,
          :neighborhood,
          :city,
          :state,
          :country
        )
      end
    end
  end
end
