source "https://rubygems.org"

# Rails framework
gem "rails", "~> 8.1.2"

# Database adapter (SQLite)
gem "sqlite3", ">= 2.1"

# Web server
gem "puma", ">= 5.0"

gem "rack-cors"

# Background job, caching, websockets (Rails 8 built-ins)
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Faster boot via caching
gem "bootsnap", require: false

# For containerized deployment
gem "kamal", require: false

# Asset caching/compression acceleration
gem "thruster", require: false

# Image transformations for Active Storage
gem "image_processing", "~> 1.2"

# Timezone data for Windows
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Uncomment if you’ll use CORS for APIs
# gem "rack-cors"

# -----------------------------------------------------
# Development & Test Tools
# -----------------------------------------------------
group :development, :test do
  # Debugger for Ruby
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"

  # Security auditing
  gem "bundler-audit", require: false
  gem "brakeman", require: false

  # Code style
  gem "rubocop-rails-omakase", require: false
end

# -----------------------------------------------------
# Test Environment (BDD + TDD)
# -----------------------------------------------------
group :test do
  # RSpec for unit/integration tests
  gem "rspec-rails", "~> 8.0"

  # Cucumber for BDD (Behavior-Driven Development)
  gem "cucumber-rails", "~> 4.0", require: false

  # Cleans database before each test run
  gem "database_cleaner-active_record"
end
