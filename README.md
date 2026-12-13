# Weather and Air Quality Companion

## Developer

Paraspreet Singh

## Course

PROG31975 Advanced Mobile App Development
Assignment 4

## Project Description

WeatherAppParaspreet is a SwiftUI application that
allows users to search for cities and view their
weather, air quality and upcoming forecast.

## Features

- City search with multiple matching locations
- Current temperature and weather conditions
- Feels-like, high and low temperatures
- Humidity and wind speed
- US Air Quality Index and category
- PM2.5 and PM10 pollutant measurements
- Eight-hour weather forecast
- Precipitation probability
- Manual refresh and pull-to-refresh
- Last updated timestamp
- Persistent favourite city
- Home screen weather widget
- Loading, empty and error states
- Retry functionality

## Technologies

- Swift
- SwiftUI
- MVVM Architecture
- REST API
- URLSession
- Async/Await
- Codable
- UserDefaults
- WidgetKit
- App Groups

## APIs

Open-Meteo Geocoding API
https://geocoding-api.open-meteo.com/v1/search

Open-Meteo Weather API
https://api.open-meteo.com/v1/forecast

Open-Meteo Air Quality API
https://air-quality-api.open-meteo.com/v1/air-quality

Weather and geocoding data are provided by Open-Meteo.
Air quality data is provided by CAMS via Open-Meteo.

## Architecture

Models represent the decoded API responses.

Views display weather information and user controls.

WeatherViewModel manages application state, selected
cities, loading, errors and user actions.

WeatherService handles networking and JSON decoding.

FavouriteService manages persistent local storage.

## Widget Integration

The iPhone application and widget use the App Group:

group.com.paraspreet.WeatherAppParaspreet

The application encodes a weather summary and saves
it in shared UserDefaults.

The widget reads the shared weather summary and shows
the selected city, temperature and condition.

The app requests a widget timeline reload when new
weather data is available.

The widget also requests a timeline refresh after
30 minutes. Actual refresh timing is controlled by iOS.

The widget does not make additional API requests.
It displays the last successful summary saved by
the main application.

A placeholder is displayed when no data is available.

## Running the Project

1. Open WeatherAppParaspreet.xcodeproj in Xcode.
2. Select an iPhone simulator running iOS 17 or later.
3. Select the WeatherAppParaspreet scheme.
4. Build and run the application.
5. Search and select a city.
6. Add the Weather Companion widget to the Home Screen.

App Group signing configuration may be required
for physical device testing.

## Testing Checklist

- Search for different cities.
- Check current weather measurements.
- Verify AQI and pollutant units.
- Check the hourly forecast.
- Save a favourite and relaunch the app.
- Refresh weather information.
- Test empty and invalid city searches.
- Test network errors.
- Test rapid city selection.
- Verify widget data updates and placeholders.
