import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'features/tasks/data/datasources/task_remote_datasource.dart';
import 'features/tasks/data/repositories/task_repository_impl.dart';
import 'features/tasks/presentation/providers/task_provider.dart';
import 'features/tasks/presentation/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos la nueva paleta de colores
    const Color primaryColor = Color(0xFF00796B); // Teal principal
    const Color secondaryColor = Color(0xFF00ACC1); // Cian para acentos

    return MultiProvider(
      providers: [
        Provider(
          create: (_) => http.Client(),
        ),
        Provider(
          create: (context) => TaskRemoteDataSource(
            client: context.read<http.Client>(),
          ),
        ),
        Provider(
          create: (context) => TaskRepositoryImpl(
            remoteDataSource: context.read<TaskRemoteDataSource>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => TaskProvider(
            repository: context.read<TaskRepositoryImpl>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Task Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            primary: primaryColor,
            secondary: secondaryColor,
            background: const Color(0xFFF5F5F5), // Fondo ligeramente gris
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          appBarTheme: const AppBarTheme(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white, // Color de texto e iconos en AppBar
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const HomePage(),
      ),
    );
  }
}