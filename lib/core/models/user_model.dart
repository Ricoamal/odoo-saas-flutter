import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

enum UserRole {
  @JsonValue('owner')
  owner,
  @JsonValue('provider')
  provider,
  @JsonValue('tenant')
  tenant,
}

@JsonSerializable()
class User {
  final String id;
  final String email;
  final String name;
  final String companyName;
  final UserRole role;
  final String? avatar;
  final DateTime createdAt;
  final bool isActive;
  final Map<String, dynamic>? permissions;
  final String? providerId; // For tenants, links to their provider
  final String? ownerId; // For providers, links to the platform owner

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.companyName,
    required this.role,
    this.avatar,
    required this.createdAt,
    required this.isActive,
    this.permissions,
    this.providerId,
    this.ownerId,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? companyName,
    UserRole? role,
    String? avatar,
    DateTime? createdAt,
    bool? isActive,
    Map<String, dynamic>? permissions,
    String? providerId,
    String? ownerId,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
      permissions: permissions ?? this.permissions,
      providerId: providerId ?? this.providerId,
      ownerId: ownerId ?? this.ownerId,
    );
  }

  // Role-based getters
  bool get isOwner => role == UserRole.owner;
  bool get isProvider => role == UserRole.provider;
  bool get isTenant => role == UserRole.tenant;
  
  // Legacy getters for backward compatibility
  bool get isAdmin => isOwner || isProvider;
  bool get isCustomer => isTenant;
}
