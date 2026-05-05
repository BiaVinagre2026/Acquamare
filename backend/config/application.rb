require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module AcquamareApi
  class Application < Rails::Application
    config.load_defaults 7.2
    config.api_only = true
    config.time_zone = "America/Sao_Paulo"

    config.active_job.queue_adapter = :async
    config.active_record.schema_format = :ruby

    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins ENV.fetch("FRONTEND_URL", "http://localhost:3100"),
                "http://localhost:3200",
                "http://localhost:3300",
                "http://127.0.0.1:3100",
                "http://127.0.0.1:3200",
                "http://127.0.0.1:3300",
                "http://127.0.0.1:5173"
        resource "*",
                 headers: :any,
                 methods: %i[get post put patch delete options head],
                 expose: ["X-Cart-Token"]
      end
    end
  end
end
