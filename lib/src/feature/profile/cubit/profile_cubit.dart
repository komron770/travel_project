import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileLoading()) {
    load();
  }

  Future<void> load() async {
    emit(const ProfileLoading());
    emit(
      const ProfileLoaded(
        avatarUrl:
            'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        user: (
          name: 'Azizbek Karimov',
          phone: '+998 98 123 45 67',
          location: "Toshkent, O'zbekiston",
        ),
        stats: [
          (label: 'Hive Chiptalar', value: '2 ta'),
          (label: 'Appwrite Hujjatlar', value: '3 ta'),
        ],
        supportTitle: "Qo'llab-quvvatlash (URL Launcher)",
        support: [
          (
            icon: Icons.call_outlined,
            title: "Qo'ng'iroq markazi (+998 78 140 02 00)",
          ),
          (icon: Icons.send_outlined, title: 'Telegram kanal (@trippass_uz)'),
          (
            icon: Icons.location_on_outlined,
            title: 'Toshkent Aeroporti (Xarita)',
          ),
          (icon: Icons.link, title: 'Aviakompaniya rasmiy sayti'),
        ],
      ),
    );
  }
}
