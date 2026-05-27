import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class ApiService {
  final String baseUrl = 'http://localhost:3000/api';

  Future<Map<String, dynamic>> getAllData() async {
    final response = await http.get(Uri.parse('$baseUrl/data'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<MealLog> addMeal(MealLog meal) async {
    final response = await http.post(
      Uri.parse('$baseUrl/meals'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(meal.toJson()),
    );
    if (response.statusCode == 201) {
      return MealLog.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add meal');
    }
  }

  Future<WorkoutLog> addWorkout(WorkoutLog workout) async {
    final response = await http.post(
      Uri.parse('$baseUrl/workouts'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(workout.toJson()),
    );
    if (response.statusCode == 201) {
      return WorkoutLog.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add workout');
    }
  }

  Future<UserProfile> updateProfile(UserProfile profile) async {
    final response = await http.post(
      Uri.parse('$baseUrl/profile'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(profile.toJson()),
    );
    if (response.statusCode == 200) {
      return UserProfile.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update profile');
    }
  }

  Future<void> deleteMeal(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/meals/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete meal');
    }
  }

  Future<void> deleteWorkout(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/workouts/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete workout');
    }
  }
}
