import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/getWeather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_view.dart';
//video 51

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: BlocBuilder<GetWeatherCubit, WeatherStates>(
          builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: getThemeColor(
                BlocProvider.of<GetWeatherCubit>(context)
                        .weatherModel
                        ?.weatherCondition ??
                    'Clear',
              ),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: getThemeColor(
                BlocProvider.of<GetWeatherCubit>(context)
                        .weatherModel
                        ?.weatherCondition ??
                    'Clear',
              ),
            ),
          ),
          home: const HomeView(),
        );
      }),
    );
  }
}

MaterialColor getThemeColor(String weatherCondition) {
  final c = weatherCondition.toLowerCase();
  if (c.contains('sunny') || c.contains('clear')) return Colors.orange;
  if (c.contains('rain') || c.contains('drizzle')) return Colors.blue;
  if (c.contains('snow') || c.contains('sleet') || c.contains('ice')) return Colors.lightBlue;
  if (c.contains('thunder') || c.contains('storm')) return Colors.deepPurple;
  if (c.contains('cloud') || c.contains('overcast')) return Colors.grey;
  if (c.contains('mist') || c.contains('fog')) return Colors.blueGrey;
  return Colors.blue;
}
