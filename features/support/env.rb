require 'cucumber/rails'

ActionController::Base.allow_rescue = false

begin
  DatabaseCleaner.strategy = :transaction
rescue NameError
  raise "You need to add database_cleaner to your Gemfile (in the :test group) if you wish to use it."
end

Cucumber::Rails::Database.javascript_strategy = :truncation

require 'database_cleaner/active_record'
DatabaseCleaner.strategy = :truncation

Before do
  DatabaseCleaner.clean
end

require File.expand_path('../../../spec/rails_helper', __FILE__)
include Rack::Test::Methods
def app
  Rails.application
end
