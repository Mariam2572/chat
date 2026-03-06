import 'package:chat/core/constant/firebase_constant.dart';
import 'package:equatable/equatable.dart';
import 'dart:convert';

class UserModel extends Equatable {
  final String? _userId;
  final String? _firstName;
  final String? _lastName;
  final String? _email;
  final String? _phoneNumber;

  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get userId => _userId;
  String? get name => _firstName;
  String? get email => _email;
  String? get phoneNumber => _phoneNumber;

  @override
  List<Object?> get props => [_userId, _firstName, _lastName, _email, _phoneNumber];

  const UserModel(
      { String? userId,
       String? firstName,
       String? lastName,
       String? email,
       String? phoneNumber})
      : _userId = userId,
        _firstName = firstName,
        _lastName = lastName,
        _email = email,
        _phoneNumber = phoneNumber;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      FirebaseConstants.uesrId: _userId,
      FirebaseConstants.firstName: _firstName,
      FirebaseConstants.lastName: _lastName,
      FirebaseConstants.email: _email,
      FirebaseConstants.phoneNumber: _phoneNumber,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map[FirebaseConstants.uesrId] != null
          ? map[FirebaseConstants.uesrId] as String
          : null,
      firstName: map[FirebaseConstants.firstName] != null
          ? map[FirebaseConstants.firstName] as String
          : null,
      lastName: map[FirebaseConstants.lastName] != null
          ? map[FirebaseConstants.lastName] as String
          : null,
      email: map[FirebaseConstants.email] != null
          ? map[FirebaseConstants.email] as String
          : null,
      phoneNumber: map[FirebaseConstants.phoneNumber] != null
          ? map[FirebaseConstants.phoneNumber] as String
          : null,
    );
  }
  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromMap(json.decode(source));

  UserModel copyWith({
    String? userId,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
  }) {
    return UserModel(
      userId: userId ?? _userId,
      firstName: firstName ?? _firstName,
      lastName: lastName ?? _lastName,
      email: email ?? _email,
      phoneNumber: phoneNumber ?? _phoneNumber,
    );
  }
}
