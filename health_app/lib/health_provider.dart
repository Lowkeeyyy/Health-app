import 'package:flutter/material.dart';
import 'models.dart';
import 'api_service.dart';

class HealthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  UserProfile? _profile;
  List<MealLog> _meals = [];
  List<WorkoutLog> _workouts = [];
  bool _isLoading = false;

  UserProfile? get profile => _profile;
  List<MealLog> get meals => _meals;
  List<WorkoutLog> get workouts => _workouts;
  bool get isLoading => _isLoading;

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();
    try {
      final data = await _apiService.getAllData();
      _profile = UserProfile.fromJson(data['profile']);
      _meals = (data['meals'] as List).map((m) => MealLog.fromJson(m)).toList();
      _workouts = (data['workouts'] as List).map((w) => WorkoutLog.fromJson(w)).toList();
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addMeal(MealLog meal) async {
    try {
      final newMeal = await _apiService.addMeal(meal);
      _meals.add(newMeal);
      notifyListeners();
    } catch (e) {
      print('Error adding meal: $e');
    }
  }

  Future<void> deleteMeal(String id) async {
    try {
      await _apiService.deleteMeal(id);
      _meals.removeWhere((m) => m.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting meal: $e');
    }
  }

  Future<void> addWorkout(WorkoutLog workout) async {
    try {
      final newWorkout = await _apiService.addWorkout(workout);
      _workouts.add(newWorkout);
      notifyListeners();
    } catch (e) {
      print('Error adding workout: $e');
    }
  }

  Future<void> deleteWorkout(String id) async {
    try {
      await _apiService.deleteWorkout(id);
      _workouts.removeWhere((w) => w.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting workout: $e');
    }
  }

  Future<void> updateProfile(UserProfile profile) async {
    try {
      final updatedProfile = await _apiService.updateProfile(profile);
      _profile = updatedProfile;
      notifyListeners();
    } catch (e) {
      print('Error updating profile: $e');
    }
  }

  // Logic from prototype
  double get monthlyCaloriesConsumed {
    // Filter by current month logic can be added here
    return _meals.fold(0, (sum, item) => sum + item.calories);
  }

  double get monthlyWorkoutCalories {
    return _workouts.fold(0, (sum, item) => sum + item.caloriesBurned);
  }

  double get monthlyCalorieTarget {
    if (_profile == null) return 2000 * 30; // Default
    // Basic calculation based on profile
    double bmr = 370.0 + (21.6 * (_profile!.weightKg ?? 70) * 0.8); // Simple estimation
    double deficit = ((_profile!.weightKg ?? 70) * _profile!.weeklyLossRate * 7700.0) / 7.0;
    double dailyTarget = (bmr * _profile!.activityMultiplier) - deficit;
    return dailyTarget * 30; // Monthly
  }
}
