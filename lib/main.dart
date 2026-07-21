import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/dzikir/data/datasources/dzikir_local_datasource.dart';
import 'features/dzikir/data/repositories/dzikir_repository_impl.dart';
import 'features/dzikir/domain/usecases/get_dzikir.dart';
import 'features/dzikir/domain/usecases/increment_count.dart';
import 'features/dzikir/domain/usecases/reset_count.dart';
import 'features/dzikir/presentation/cubits/dzikir_cubit.dart';
import 'features/dzikir/presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();

  // Data sources
  final localDataSource = DzikirLocalDataSourceImpl(
    sharedPreferences: sharedPreferences,
  );

  // Repositories
  final repository = DzikirRepositoryImpl(localDataSource: localDataSource);

  // Use cases
  final getDzikir = GetDzikir(repository);
  final incrementCount = IncrementCount(repository);
  final resetCount = ResetCount(repository);

  runApp(
    BlocProvider(
      create: (_) => DzikirCubit(
        getDzikir: getDzikir,
        incrementCount: incrementCount,
        resetCount: resetCount,
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dzikir Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
