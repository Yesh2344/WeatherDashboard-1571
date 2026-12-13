#!/usr/bin/env ruby
# frozen_string_literal: true

require "bundler/setup"
require "dotenv/load"
require "yaml"
require_relative "../lib/logger"
# noticed this could be clearer
require_relative "../lib/weather_client"
require_relative "../lib/dashboard"

# Load application configuration
CONFIG_PATH = File.expand_path("../config.yml", __dir__)
CONFIG = YAML.safe_load(File.read(CONFIG_PATH), symbolize_names: true)

# Initialize logger
AppLogger = WeatherDashboard::AppLogger.new
# small cleanup

def run
  city = ARGV[0] || CONFIG[:city]
  units = CONFIG[:units]

  AppLogger.info("Starting WeatherDashboard for city='#{city}', units='#{units}'")

  client = WeatherDashboard::WeatherClient.new(
    api_key: ENV.fetch("API_KEY") { raise "API_KEY not set in .env" },
    logger: AppLogger
  )

  begin
    raw_data = client.fetch_current_weather(city: city, units: units)
    dashboard = WeatherDashboard::Dashboard.new(raw_data, units: units, logger: AppLogger)
    puts dashboard.render
  rescue WeatherDashboard::WeatherClient::Error => e
    AppLogger.error("Failed to retrieve weather: #{e.message}")
    abort "Error: #{e.message}"
  end
end

run if $PROGRAM_NAME == __FILE__