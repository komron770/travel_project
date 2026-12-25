import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../feature/document/cubit/document_cubit.dart';
import '../../feature/home/cubit/home_cubit.dart';
import '../../feature/profile/cubit/profile_cubit.dart';
import '../../feature/ticket/cubit/ticket_cubit.dart';
import '../const/theme/app_theme.dart';
import 'main_shell.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit()),
        BlocProvider(create: (_) => TicketCubit()),
        BlocProvider(create: (_) => DocumentCubit()),
        BlocProvider(create: (_) => ProfileCubit()),
      ],
      child: MaterialApp(
        title: 'Travel',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}
