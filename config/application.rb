require_relative "boot"

require "rails"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_mailbox/engine"
require "action_text/engine"
require "action_view/railtie"
require "action_cable/engine"
# require "rails/test_unit/railtie"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module StoreModelAnnotaterb
  class Application < Rails::Application
    # Always use UTC
    ENV["TZ"] = "UTC"
    config.time_zone = "UTC"

    config.generators do |g|
      g.test_framework :rspec

      g.helper false
      g.system_tests false

      # Don't generate specs for these
      g.model_specs false
      g.controller_specs false
      g.helper_specs false
      g.routing_specs false
      g.view_specs false

      g.after_generate do |files|
        # If we generated with -p (pretend), the files won't exist, so no need to process them
        parsable_files = files.filter { |file| File.exist?(file) && file.end_with?(".rb") }
        next if parsable_files.empty?

        # After generating files, automatically fix them with rubocop
        system(
          *%w[bundle
              exec
              rubocop
              --autocorrect-all
              --fail-level=E
              --format=quiet
              --no-display-cop-names],
          *parsable_files,
          exception: true,
        )

        # Annotate any models/fixtures/factores we generate after the migration has run
        system(*%w[bundle exec annotaterb models], exception: true)
      end
    end
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    # Don't generate system test files.
    config.generators.system_tests = nil
  end
end
