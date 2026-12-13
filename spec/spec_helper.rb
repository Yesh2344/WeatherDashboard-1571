# frozen_string_literal: true

require "bundler/setup"
require "dotenv/load"
require "rspec"
require "webmock/rspec"

# Configure RSpec
RSpec.configure do |config|
  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  # Enable focus filtering
  config.filter_run_when_matching :focus

  # Allow real HTTP connections only when explicitly allowed
  WebMock.disable_net_connect!(allow_localhost: true)
end