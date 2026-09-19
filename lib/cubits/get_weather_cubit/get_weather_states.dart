import 'package:weather_app/models/weather_model.dart';

abstract class WeatherStates{}
class InitialState extends WeatherStates{}
class WeatherLoadedState extends WeatherStates{
  WeatherModel weatherModel;
  WeatherLoadedState({required this.weatherModel});
}
class WeatherFailureState extends WeatherStates{}
