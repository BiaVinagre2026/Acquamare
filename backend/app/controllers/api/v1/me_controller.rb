module Api
  module V1
    class MeController < ApplicationController
      before_action :require_customer!

      def show
        render json: { data: CustomerSerializer.render(current_customer) }
      end

      def update
        if current_customer.update(customer_params)
          render json: { data: CustomerSerializer.render(current_customer.reload) }
        else
          validation_error(current_customer)
        end
      end

      private

      def customer_params
        permitted = params.require(:customer).permit(:name, :email, :phone, :password, :password_confirmation)
        if permitted[:password].blank?
          permitted.except(:password, :password_confirmation)
        else
          permitted
        end
      end
    end
  end
end
