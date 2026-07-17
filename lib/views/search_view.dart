import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class SearchView extends StatelessWidget {
  const SearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search a city')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onSubmitted: (value) async{
              WeatherModel weatherModel = await WeatherService(dio: Dio()).getWeather(value);
              Navigator.pop(context);
            },
            
            decoration: const InputDecoration(
              
              contentPadding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              suffixIcon: Icon(Icons.search),
              suffixIconColor: Colors.green,
              hintText: 'Enter a city name',
              labelText: 'Search',
              border: OutlineInputBorder(
               // borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.green)
              ), 
              enabledBorder: OutlineInputBorder(
                //borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.blue)
              ),
              focusedBorder: OutlineInputBorder(
                //borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.green)
              ), 
            ),          
          ),
        ),
      ),
    );
    
  }
}
