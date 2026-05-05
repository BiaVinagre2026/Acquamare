module Api
  module V1
    class SessionsController < ApplicationController
      def create
        customer = Customer.active.find_by(email: params.require(:email).to_s.strip.downcase)

        if customer&.authenticate(params.require(:password))
          customer.update!(last_login_at: Time.current)
          render json: {
            data: CustomerSerializer.render(customer),
            token: customer_token(customer)
          }
        else
          render json: { error: "E-mail ou senha inválidos" }, status: :unauthorized
        end
      end
    end
  end
end
