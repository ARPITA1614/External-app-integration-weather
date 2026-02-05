class WeatherController < ApplicationController
  def index
    if params[:city].present?
      api_key = Rails.application.credentials.openweather[:api_key]

      response = Faraday.get("https://api.openweathermap.org/data/2.5/weather", {
        q: params[:city],
        appid: api_key,
        units: "metric"
      })

      if response.success?
        @weather_data = JSON.parse(response.body)
      else
        flash.now[:alert] = "City not found or API error"
      end
    end
  end
end