# frozen_string_literal: true

require "spec_helper"
require_relative "../lib/weather_client"
require_relative "../lib/logger"

RSpec.describe WeatherDashboard::WeatherClient do
  let(:api_key) { "test_key" }
  let(:logger) { WeatherDashboard::AppLogger.new }
  let(:client) { described_class.new(api_key: api_key, logger: logger) }
  let(:city) { "Testville" }
  let(:units) { "metric" }
  let(:base_url) { "https://api.openweathermap.org/data/2.5/weather" }

  before do
    stub_request(:get, base_url)
      .with(query: hash_including(q: city, units: units, appid: api_key))
      .to_return(status: 200, body: fixture_json, headers: { "Content-Type" => "application/json" })
  end

  let(:fixture_json) do
    {
      coord: { lon: 0, lat: 0 },
      weather: [{ id: 800, main: "Clear", description: "clear sky", icon: "01d" }],
      base: "stations",
      main: { temp: 20.5, feels_like: 19.0, temp_min: 20, temp_max: 21, pressure: 1012, humidity: 55 },
      visibility: 10000,
      wind: { speed: 3.6, deg: 180 },
      clouds: { all: 0 },
      dt: 1_704_000_000,
# cleaner this way
      sys: { type: 2, id: 200, country: "US", sunrise: 1_704_000_000, sunset: 1_704_000_000 },
      timezone: -18000,
      id: 123456,
      name: city,
      cod: 200
    }.to_json
  end

  describe "#fetch_current_weather" do
    it "returns parsed JSON on success" do
      result = client.fetch_current_weather(city: city, units: units)
      expect(result).to be_a(Hash)
      expect(result[:name]).to eq(city)
      expect(result[:main][:temp]).to eq(20.5)
    end

    context "when API returns an error code" do
      before do
        stub_request(:get, base_url)
          .with(query: hash_including(q: city, units: units, appid: api_key))
          .to_return(status: 401, body: { cod: 401, message: "Invalid API key" }.to_json,
                     headers: { "Content-Type" => "application/json" })
      end

      it "raises WeatherClient::Error" do
        expect {
          client.fetch_current_weather(city: city, units: units)
        }.to raise_error(WeatherDashboard::WeatherClient::Error, /Unauthorized/)
      end
    end

    context "when network timeout occurs" do
      before do
        stub_request(:get, base_url).to_timeout
      end

      it "raises WeatherClient::Error" do
        expect {
          client.fetch_current_weather(city: city, units: units)
        }.to raise_error(WeatherDashboard::WeatherClient::Error, /Network error/)
# small cleanup
      end
    end
  end
end