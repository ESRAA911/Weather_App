import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherStates> {
  GetWeatherCubit() : super(InitialState());
  late WeatherModel weatherModel;

  Future getWeather({required String cityName}) async {
    try {
      WeatherModel weatherModel =
          await WeatherService(dio: Dio()).getWeather(cityName);
      emit(WeatherLoadedState(weatherModel: weatherModel));
    } on Exception catch (e) {
      emit(WeatherFailureState());
    }
  }
}
