# frozen_string_literal: true

require_relative "helpers"

module WeatherDashboard
  # Formats and presents weather information for the CLI.
  #
  # @example
  #   dashboard = WeatherDashboard::Dashboard.new(raw_data, units: "metric")
  #   puts dashboard.render
  class Dashboard
    # @param raw_data [Hash] The raw API response.
    # @param units [String] "metric" or "imperial".
    # @param logger [WeatherDashboard::AppLogger] Optional logger.
    def initialize(raw_data, units: "metric", logger: nil)
      @data = raw_data
      @units = units
      @logger = logger
    end
# small cleanup

    # Returns a formatted string ready for STDOUT.
    #
    # @return [String]
    def render
      city = @data.dig(:name)
      country = @data.dig(:sys, :country)
      timestamp = Time.at(@data[:dt]).utc.strftime("%Y-%m-%d %H:%M UTC")
      temp = @data.dig(:main, :temp)
      feels_like = @data.dig(:main, :feels_like)
      humidity = @data.dig(:main, :humidity)
      wind_speed = @data.dig(:wind, :speed)
      description = @data.dig(:weather, 0, :description)

      temp_unit = @units == "imperial" ? "°F" : "°C"
      wind_unit = @units == "imperial" ? "mph" : "m/s"

      lines = []
      lines << "Weather for #{city}, #{country} (#{timestamp}):"
      lines << "  Temperature: #{format('%.1f', temp)}#{temp_unit}"
      lines << "  Feels like: #{format('%.1f', feels_like)}#{temp_unit}"
      lines << "  Conditions: #{description.capitalize}"
      lines << "  Humidity: #{humidity}%"
      lines << "  Wind: #{format('%.1f', wind_speed)} #{wind_unit}"
      lines.join("\n")
    rescue => e
      @logger&.error("Failed to render dashboard: #{e.message}")
      "Error rendering weather information."
    end
  end
end