import 'dart:convert';

class UserProfile {
  String name;
  String email;
  bool isEmailVerified;
  DateTime? lastCloudSync;
  double? weightKg;
  double? heightCm;
  int? age;
  bool isMale;
  double? rawBodyFatPercentage;
  bool isSouthAsian;
  double targetBodyFatPercentage;
  double activityMultiplier;
  double weeklyLossRate;

  UserProfile({
    this.name = "My Profile",
    this.email = "",
    this.isEmailVerified = false,
    this.lastCloudSync,
    this.weightKg,
    this.heightCm,
    this.age,
    this.isMale = true,
    this.rawBodyFatPercentage,
    this.isSouthAsian = true,
    this.targetBodyFatPercentage = 14.0,
    this.activityMultiplier = 1.2,
    this.weeklyLossRate = 0.0075,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] ?? "My Profile",
    email: json['email'] ?? "",
    isEmailVerified: json['isEmailVerified'] ?? false,
    lastCloudSync: json['lastCloudSync'] != null ? DateTime.parse(json['lastCloudSync']) : null,
    weightKg: (json['weightKg'] as num?)?.toDouble(),
    heightCm: (json['heightCm'] as num?)?.toDouble(),
    age: json['age'] as int?,
    isMale: json['isMale'] ?? true,
    rawBodyFatPercentage: (json['rawBodyFatPercentage'] as num?)?.toDouble(),
    isSouthAsian: json['isSouthAsian'] ?? true,
    targetBodyFatPercentage: (json['targetBodyFatPercentage'] as num? ?? 14.0).toDouble(),
    activityMultiplier: (json['activityMultiplier'] as num? ?? 1.2).toDouble(),
    weeklyLossRate: (json['weeklyLossRate'] as num? ?? 0.0075).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'isEmailVerified': isEmailVerified,
    'lastCloudSync': lastCloudSync?.toIso8601String(),
    'weightKg': weightKg,
    'heightCm': heightCm,
    'age': age,
    'isMale': isMale,
    'rawBodyFatPercentage': rawBodyFatPercentage,
    'isSouthAsian': isSouthAsian,
    'targetBodyFatPercentage': targetBodyFatPercentage,
    'activityMultiplier': activityMultiplier,
    'weeklyLossRate': weeklyLossRate,
  };
}

class MealLog {
  String id;
  DateTime date;
  String category;
  String? customName;
  double calories;
  double? weightGrams;
  String? cuisineType;
  double? proteinGrams;
  double? carbsGrams;
  double? fatGrams;
  double? fiberGrams;

  MealLog({
    required this.id,
    required this.date,
    required this.category,
    this.customName,
    required this.calories,
    this.weightGrams,
    this.cuisineType,
    this.proteinGrams,
    this.carbsGrams,
    this.fatGrams,
    this.fiberGrams,
  });

  factory MealLog.fromJson(Map<String, dynamic> json) => MealLog(
    id: json['id'],
    date: DateTime.parse(json['date']),
    category: json['category'],
    customName: json['customName'],
    calories: (json['calories'] as num).toDouble(),
    weightGrams: (json['weightGrams'] as num?)?.toDouble(),
    cuisineType: json['cuisineType'],
    proteinGrams: (json['proteinGrams'] as num?)?.toDouble(),
    carbsGrams: (json['carbsGrams'] as num?)?.toDouble(),
    fatGrams: (json['fatGrams'] as num?)?.toDouble(),
    fiberGrams: (json['fiberGrams'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'category': category,
    'customName': customName,
    'calories': calories,
    'weightGrams': weightGrams,
    'cuisineType': cuisineType,
    'proteinGrams': proteinGrams,
    'carbsGrams': carbsGrams,
    'fatGrams': fatGrams,
    'fiberGrams': fiberGrams,
  };
}

class WorkoutLog {
  String id;
  DateTime date;
  String workoutType;
  double caloriesBurned;

  WorkoutLog({
    required this.id,
    required this.date,
    required this.workoutType,
    required this.caloriesBurned,
  });

  factory WorkoutLog.fromJson(Map<String, dynamic> json) => WorkoutLog(
    id: json['id'],
    date: DateTime.parse(json['date']),
    workoutType: json['workoutType'],
    caloriesBurned: (json['caloriesBurned'] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'workoutType': workoutType,
    'caloriesBurned': caloriesBurned,
  };
}
