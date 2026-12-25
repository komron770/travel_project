import 'package:flutter_bloc/flutter_bloc.dart';

import 'document_state.dart';

class DocumentCubit extends Cubit<DocumentState> {
  DocumentCubit() : super(const DocumentLoading()) {
    load();
  }

  Future<void> load() async {
    emit(const DocumentLoading());
    emit(
      const DocumentLoaded(
        title: 'Hujjatlar va Yuklash',
        intro:
            "PDF, chiptalar, passport va viza skanerlarni Appwrite'ga saqlang",
        permissionTitle: 'Galereya va Fayllar ruxsati',
        permissionSubtitle: 'Ruxsat berilgan (Permissions OK)',
        permissionStatus: 'Faol',
        savedTitle: 'Saqlangan hujjatlar',
        savedCount: '3 ta fayl',
        files: [
          (
            name: 'Istanbul_Boarding_Pass.pdf',
            meta: '1.2 MB • 18 Dek, 2026',
            type: 'pdf',
          ),
          (
            name: 'Passport_Azizbek_Salifov.jpg',
            meta: '840 KB • 15 Dek, 2026',
            type: 'image',
          ),
          (
            name: 'Antalya_Mehmonxona_Bron.pdf',
            meta: '920 KB • 12 Dek, 2025',
            type: 'pdf',
          ),
        ],
      ),
    );
  }
}
