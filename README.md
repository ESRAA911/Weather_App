# 🌦 Weather App

A Flutter app that shows the weather for a city the user searches for.

## Features
- Search for a city
- Shows current weather info for the result
- Empty state when no city has been searched yet

## Tech stack
Flutter, Dart, Cubit (flutter_bloc), Dio, WeatherAPI.com

## Project structure
lib/cubits, lib/models, lib/services, lib/views, lib/widgets

## Run locally
git clone https://github.com/ESRAA911/Weather_App.git
cd Weather_App
flutter pub get
flutter run

Get a free API key from weatherapi.com and add it in lib/services/weather_service.dart. Never commit a real key.
