import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/widgets/brand_header.dart';
import '../../../core/widgets/section_header.dart';
import '../cubit/document_cubit.dart';
import '../cubit/document_state.dart';
import '../widgets/permission_card.dart';
import '../widgets/saved_file_row.dart';
import '../widgets/upload_actions.dart';

class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<DocumentCubit, DocumentState>(
          builder: (context, state) {
            if (state is! DocumentLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                const BrandHeader(
                  badge: 'Appwrite Bucket',
                  badgeIcon: Icons.cloud_outlined,
                ),
                const SizedBox(height: 20),
                Text(
                  state.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  state.intro,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 18),
                PermissionCard(
                  title: state.permissionTitle,
                  subtitle: state.permissionSubtitle,
                  status: state.permissionStatus,
                ),
                const SizedBox(height: 12),
                const UploadActions(),
                const SizedBox(height: 24),
                SectionHeader(
                  title: state.savedTitle,
                  trailing: state.savedCount,
                ),
                const SizedBox(height: 4),
                for (final file in state.files)
                  SavedFileRow(name: file.name, meta: file.meta, type: file.type),
              ],
            );
          },
        ),
      ),
    );
  }
}
