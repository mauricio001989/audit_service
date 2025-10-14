# ==============================================================================================
# Gemfile - Project dependencies
# ==============================================================================================
#
# 📌 Organization rules:
# 1. Gems are listed in alphabetical order within each group.
# 2. Groups are split by environment:
#    - Default (no group): required in all environments.
#    - :development       → used only in local dev environment.
#    - :test              → used only in test environment.
#    - :development, :test → shared by both dev and test.
# 3. Each gem has a short English description (and link if needed).
#
# ✨ Why English comments?
# To keep documentation consistent and accessible for all developers.
#
# ==============================================================================================

source "https://rubygems.org"

# ==============================================================================================
# Core Rails stack
# ==============================================================================================
gem 'active_model_serializers'                      # Serializers for JSON APIs
gem 'mongoid', '~> 9.0'                             # Use mongo as the database
gem 'puma', '>= 5.0'                                # Web server
gem 'rails', '~> 8.0.3'                             # Rails framework
gem 'tzinfo-data', platforms: %i[ windows jruby ]   # Timezone support for Windows/JRuby

# ==============================================================================================
# API / Pagination / image
# ==============================================================================================
gem 'jbuilder'                                      # Build JSON responses
gem 'pagy'                                          # Fast pagination
gem 'has_scope'                                     # Add filters to the response

# ==============================================================================================
# Infra / Cache / Queue / Realtime
# ==============================================================================================
gem 'bunny', '~> 2.22'
gem 'bootsnap', require: false                      # Speed up boot time
gem 'kamal', require: false                         # Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem 'thruster', require: false                      # Asset compression for Puma

# ==============================================================================================
# Development / Test
# ==============================================================================================
group :development, :test do
  gem 'amazing_print'                         # pretty print moderno
  gem 'byebug'                                # Interactive debugging
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
  gem 'dotenv-rails'
end
