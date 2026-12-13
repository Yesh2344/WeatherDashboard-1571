# frozen_string_literal: true

module WeatherDashboard
  # Miscellaneous helper methods.
  module Helpers
    module_function

    # Converts temperature between metric and imperial.
    #
    # @param temp [Float] Temperature value.
    # @param from_units [String] "metric" or "imperial".
    # @param to_units [String] "metric" or "imperial".
    # @return [Float] Converted temperature.
    def convert_temperature(temp, from_units:, to_units:)
      return temp if from_units == to_units

      if from_units == "metric" && to_units == "imperial"
        (temp * 9.0 / 5) + 32
      elsif from_units == "imperial" && to_units == "metric"
        (temp - 32) * 5.0 / 9
      else
        raise ArgumentError, "Unsupported unit conversion: #{from_units} -> #{to_units}"
      end
    end
  end
end