module Api
  module V1
    module Admin
      class SessionsController < ApplicationController
        def create
          admin = AdminUser.active.find_by(email: params.require(:email).to_s.strip.downcase)

          if admin&.authenticate(params.require(:password))
            admin.update!(last_login_at: Time.current)
            render json: {
              data: admin_payload(admin),
              token: admin_token(admin)
            }
          else
            render json: { error: "E-mail ou senha inválidos" }, status: :unauthorized
          end
        end

        private

        def admin_payload(admin)
          {
            id: admin.id,
            name: admin.name,
            email: admin.email,
            status: admin.status,
            last_login_at: admin.last_login_at
          }
        end
      end
    end
  end
end
