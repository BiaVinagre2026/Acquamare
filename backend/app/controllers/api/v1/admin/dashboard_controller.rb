module Api
  module V1
    module Admin
      class DashboardController < ApplicationController
        before_action :require_admin!

        def show
          render json: {
            data: {
              products_count: Product.count,
              active_products_count: Product.active.count,
              orders_count: Order.count,
              pending_orders_count: Order.pending.count,
              customers_count: Customer.count,
              revenue_cents: Order.where.not(status: "canceled").sum(:total_cents)
            }
          }
        end
      end
    end
  end
end
