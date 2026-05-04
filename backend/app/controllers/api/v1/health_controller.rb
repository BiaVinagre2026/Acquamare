module Api
  module V1
    class HealthController < ApplicationController
      def show
        postgres_ok = ActiveRecord::Base.connection.active?
        redis_ok = REDIS.ping == "PONG"

        render json: {
          status: postgres_ok && redis_ok ? "ok" : "degraded",
          app: "acquamare-api",
          postgres: postgres_ok,
          redis: redis_ok,
          time: Time.current
        }
      end
    end
  end
end
