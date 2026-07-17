import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  Dio dio;
  WeatherService({required this.dio});
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = '6d0e3a895290403ea4a61835262604';
  Future<WeatherModel> getWeather(String city) async {
    try {
      Response response =
          await dio.get('$baseUrl/forecast.json?key=$apiKey&q=$city&aqi=no');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      print(weatherModel);
      return weatherModel;
    } on DioException catch (e) {
        final String errorMsg= e.response?.data['error']['message']??'Oops there is an error';
        throw Exception(errorMsg);
    } catch(e){
        throw Exception((e.toString()));
    }
  }
}
