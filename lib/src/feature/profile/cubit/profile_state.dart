import 'package:flutter/material.dart';

/// Foydalanuvchi ma'lumotlari uchun record turi.
typedef ProfileUser = ({String name, String phone, String location});

/// Statistika kartasi uchun record turi.
typedef ProfileStat = ({String label, String value});

/// Qo'llab-quvvatlash havolasi uchun record turi.
typedef SupportLink = ({IconData icon, String title});

sealed class ProfileState {
  const ProfileState();
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileLoaded extends ProfileState {
  const ProfileLoaded({
    required this.avatarUrl,
    required this.user,
    required this.stats,
    required this.supportTitle,
    required this.support,
  });

  final String avatarUrl;
  final ProfileUser user;
  final List<ProfileStat> stats;
  final String supportTitle;
  final List<SupportLink> support;
}
