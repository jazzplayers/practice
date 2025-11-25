import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProfile {
  final String uid;
  final String email;
  final String displayName;
  final DateTime? createdAt;
  final String? photoURL;

  UserProfile({
    required this.uid,
    required this.email,
    required this.displayName,
    this.createdAt,
    this.photoURL,
  });

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] as String,
      email: map['email'] as String,
      displayName: map['displayName'] as String,
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as TimeStamp).toDate()
          : null,
    );
  }
}

class Auth extends ConsumerWidget {
  const Auth({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container();
  }
}
