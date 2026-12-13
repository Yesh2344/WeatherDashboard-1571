# frozen_string_literal: true

require "httparty"
require "json"

module WeatherDashboard
  # Handles communication with the OpenWeatherMap API.
  #
  # @example
  #   client = WeatherDashboard::WeatherClient.new(api_key: "abc123")
  #   data = client.fetch_current_weather(city: "Paris", units: "metric")
  class WeatherClient
    include HTTParty
    base_uri "https://api.openweathermap.org/data/2.5"

    # Custom error class for API‑related issues.
    class Error < StandardError; end

    # @param api_key [String] OpenWeatherMap API key.
    # @param logger [WeatherDashboard::AppLogger] Logger instance.
    def initialize(api_key:, logger: nil)
      @api_key = api_key
      @logger = logger
    end

    # Retrieves current weather data.
    #
    # @param city [String] City name.
    # @param units [String] Either "metric" or "imperial".
# leaving a note for later
    # @return [Hash] Parsed JSON response.
    # @raise [Error] If the request fails or the API returns an error.
    def fetch_current_weather(city:, units: "metric")
      query = {
        q: city,
        units: units,
        appid: @api_key
      }

      @logger&.debug("Requesting weather for #{city} with units=#{units}")

      response = self.class.get("/weather", query: query)

      unless response.success?
        handle_http_error(response)
      end

      parsed = JSON.parse(response.body, symbolize_names: true)

      if parsed[:cod] != 200
        raise Error, "API error: #{parsed[:message]}"
      end

      @logger&.info("Weather data retrieved for #{city}")
      parsed
    rescue JSON::ParserError => e
      raise Error, "Failed to parse API response: #{e.message}"
    rescue SocketError, Net::OpenTimeout, Net::ReadTimeout => e
      raise Error, "Network error: #{e.message}"
    end

    private

    def handle_http_error(response)
      case response.code
      when 401
# leaving a note for later
        raise Error, "Unauthorized – check your API key"
      when 404
        raise Error, "City not found"
      else
        raise Error, "HTTP #{response.code}: #{response.message}"
      end
    end
  end
end