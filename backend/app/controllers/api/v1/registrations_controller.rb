module Api
  module V1
    class RegistrationsController < ApplicationController
      def create
        customer = Customer.new(customer_params)

        if customer.password.blank?
          customer.errors.add(:password, "não pode ficar em branco")
          return validation_error(customer)
        end

        if customer.save
          render json: {
            data: CustomerSerializer.render(customer),
            token: customer_token(customer)
          }, status: :created
        else
          validation_error(customer)
        end
      end

      private

      def customer_params
        params.require(:customer).permit(:name, :email, :phone, :password, :password_confirmation)
      end
    end
  end
end
