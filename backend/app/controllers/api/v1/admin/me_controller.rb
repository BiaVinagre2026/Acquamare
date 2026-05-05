module Api
  module V1
    module Admin
      class MeController < ApplicationController
        before_action :require_admin!

        def show
          render json: { data: admin_payload }
        end

        private

        def admin_payload
          {
            id: current_admin.id,
            name: current_admin.name,
            email: current_admin.email,
            status: current_admin.status,
            last_login_at: current_admin.last_login_at
          }
        end
      end
    end
  end
end
