module Api
  module V1
    class MeController < ApplicationController
      before_action :require_customer!

      def show
        render json: { data: CustomerSerializer.render(current_customer) }
      end
    end
  end
end
