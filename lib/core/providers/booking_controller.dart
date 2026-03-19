import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:car_app_x/features/cars_explorer/models/car.dart';

enum AppState { normal, cart }

class BookingController extends ChangeNotifier {
  AppState appState = AppState.normal;
  List<Car> cart = [];

  void changeState(AppState state) {
    appState = state;
    notifyListeners();
  }

  void addCar(Car car) {
    cart.add(car);
    notifyListeners();
  }
  
  void removeCar(Car car) {
    cart.remove(car);
    if (cart.isEmpty) {
      appState = AppState.normal;
    }
    notifyListeners();
  }
}

final bookingController = BookingController();
