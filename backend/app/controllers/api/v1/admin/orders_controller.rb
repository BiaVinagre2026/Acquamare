module Api
  module V1
    module Admin
      class OrdersController < ApplicationController
        before_action :require_admin!
        before_action :set_order, only: %i[show update]

        def index
          orders = Order.includes(:order_items).order(created_at: :desc)
          orders = orders.where(status: params[:status]) if params[:status].present?

          render json: { data: orders.map { |order| OrderSerializer.render(order) } }
        end

        def show
          render json: { data: OrderSerializer.render(@order) }
        end

        def update
          if @order.update(order_params)
            render json: { data: OrderSerializer.render(@order.reload) }
          else
            validation_error(@order)
          end
        end

        private

        def set_order
          @order = Order.includes(:order_items).find(params[:id])
        end

        def order_params
          params.require(:order).permit(:status, :payment_status)
        end
      end
    end
  end
end
