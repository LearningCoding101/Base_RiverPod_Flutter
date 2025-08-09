import 'package:json_annotation/json_annotation.dart';
import 'package:mobile/src/core/api/models/base_request.dart';

part 'example_models.g.dart';

/// Example user model to demonstrate API usage
///
/// This shows how to create data models that work with the API system
@JsonSerializable()
class User {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email}';
  }
}

/// Example login request extending BaseRequest
@JsonSerializable()
class LoginRequest extends ApiRequest {
  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'password')
  final String password;

  @JsonKey(name: 'remember_me')
  final bool rememberMe;

  LoginRequest({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  @override
  String get endpoint => '/auth/login';

  @override
  String get httpMethod => 'POST';

  @override
  String? validate() {
    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Invalid email format';
    if (password.isEmpty) return 'Password is required';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  @override
  String toString() {
    return 'LoginRequest{email: $email, rememberMe: $rememberMe}';
  }
}

/// Example login response model
@JsonSerializable()
class LoginResponse {
  @JsonKey(name: 'user')
  final User user;

  @JsonKey(name: 'access_token')
  final String accessToken;

  @JsonKey(name: 'refresh_token')
  final String refreshToken;

  @JsonKey(name: 'expires_in')
  final int expiresIn;

  @JsonKey(name: 'token_type')
  final String tokenType;

  const LoginResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
    this.tokenType = 'Bearer',
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  @override
  String toString() {
    return 'LoginResponse{user: $user, tokenType: $tokenType}';
  }
}

/// Example create user request
@JsonSerializable()
class CreateUserRequest extends ApiRequest {
  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'password')
  final String password;

  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;

  CreateUserRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });

  factory CreateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateUserRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CreateUserRequestToJson(this);

  @override
  String get endpoint => '/users';

  @override
  String get httpMethod => 'POST';

  @override
  String? validate() {
    if (name.trim().isEmpty) return 'Name is required';
    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Invalid email format';
    if (password.isEmpty) return 'Password is required';
    if (password.length < 8) return 'Password must be at least 8 characters';
    if (password != passwordConfirmation) return 'Passwords do not match';
    return null;
  }

  @override
  String toString() {
    return 'CreateUserRequest{name: $name, email: $email}';
  }
}

/// Example update user request
@JsonSerializable()
class UpdateUserRequest extends ApiRequest {
  @JsonKey(name: 'name')
  final String? name;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  final String userId;

  UpdateUserRequest({
    required this.userId,
    this.name,
    this.email,
    this.avatarUrl,
  });

  factory UpdateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);

  @override
  String get endpoint => '/users/$userId';

  @override
  String get httpMethod => 'PUT';

  @override
  String? validate() {
    if (name?.trim().isEmpty == true) return 'Name cannot be empty';
    if (email?.isEmpty == true) return 'Email cannot be empty';
    if (email != null && !email!.contains('@')) return 'Invalid email format';
    return null;
  }

  @override
  String toString() {
    return 'UpdateUserRequest{userId: $userId, name: $name, email: $email}';
  }
}
