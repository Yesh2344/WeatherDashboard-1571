# WeatherDashboard 🌤️

[![Ruby](https://img.shields.io/badge/ruby-3.2%2B-red)](https://www.ruby-lang.org/)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Build Status](https://img.shields.io/github/actions/workflow/status/yourusername/WeatherDashboard/ruby.yml?branch=main)](https://github.com/yourusername/WeatherDashboard/actions)

## Overview

WeatherDashboard is a production‑ready command‑line application that displays current weather information for a configurable city. It integrates with the **OpenWeatherMap API**, provides robust error handling, logging, and is fully tested with RSpec.

Features:

* Clean separation of concerns (client, presenter, logger)
* Environment‑based configuration (`.env`, `config.yml`)
* Detailed logs written to `log/weather_dashboard.log`
* Typed documentation using YARD style comments
* CI‑ready structure (Gemfile, RSpec, RuboCop ready)

## Prerequisites

* Ruby ≥ 3.2
* Bundler (`gem install bundler`)
* An OpenWeatherMap API key – sign up at https://openweathermap.org/api

## Installation

<!-- noticed this could be clearer -->
