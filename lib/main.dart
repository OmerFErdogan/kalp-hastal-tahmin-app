import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'data/datasources/heart_disease_remote_datasource.dart';
import 'data/repositories/heart_disease_repository_impl.dart';
import 'domain/repositories/heart_disease_repository.dart';
import 'presentation/providers/health_check_provider.dart';
import 'presentation/providers/patient_form_provider.dart';
import 'presentation/providers/prediction_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<http.Client>(
          create: (_) => http.Client(),
          dispose: (_, client) => client.close(),
        ),
        Provider<HeartDiseaseRemoteDataSource>(
          create: (context) => HeartDiseaseRemoteDataSourceImpl(
            client: context.read<http.Client>(),
          ),
        ),
        Provider<HeartDiseaseRepository>(
          create: (context) => HeartDiseaseRepositoryImpl(
            remoteDataSource: context.read<HeartDiseaseRemoteDataSource>(),
          ),
        ),
        ChangeNotifierProvider<HealthCheckProvider>(
          create: (context) => HealthCheckProvider(
            repository: context.read<HeartDiseaseRepository>(),
          ),
        ),
        ChangeNotifierProvider<PredictionProvider>(
          create: (context) => PredictionProvider(
            repository: context.read<HeartDiseaseRepository>(),
          ),
        ),
        ChangeNotifierProvider<PatientFormProvider>(
          create: (_) => PatientFormProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Kalp Hastaligi Tahmini',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.red,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
          cardTheme: CardTheme(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
