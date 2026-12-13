# frozen_string_literal: true

require "logger"

module WeatherDashboard
  # Simple wrapper around Ruby's Logger with daily rotation.
  #
  # @example
  #   logger = WeatherDashboard::AppLogger.new
  #   logger.info("Application started")
  class AppLogger
    LOG_DIR = File.expand_path("../log", __dir__)
    LOG_FILE = File.join(LOG_DIR, "weather_dashboard.log")

    # Initializes the logger, creates log directory if needed.
    def initialize
      Dir.mkdir(LOG_DIR) unless Dir.exist?(LOG_DIR)
      @logger = Logger.new(LOG_FILE, "daily")
      @logger.level = Logger::INFO
      @logger.formatter = proc do |severity, datetime, progname, msg|
        "[#{datetime.utc.iso8601}] #{severity}: #{msg}\n"
      end
    end

    # Proxy methods to the underlying Logger instance.
    %i[debug info warn error fatal unknown].each do |level|
      define_method(level) do |msg = nil, &block|
        @logger.send(level, msg, &block)
      end
    end
  end
end