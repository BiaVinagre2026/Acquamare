module Api
  module V1
    class HealthController < ApplicationController
      def show
        postgres_ok = postgres_available?
        redis_ok = redis_available?

        render json: {
          status: postgres_ok && redis_ok ? "ok" : "degraded",
          app: "acquamare-api",
          postgres: postgres_ok,
          redis: redis_ok,
          time: Time.current
        }
      end

      private

      def postgres_available?
        ActiveRecord::Base.connection.execute("SELECT 1")
        true
      rescue StandardError
        false
      end

      def redis_available?
        REDIS.ping == "PONG"
      rescue StandardError
        false
      end
    end
  end
end
