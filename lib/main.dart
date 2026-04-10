import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/core/network/api_client.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(
          create: (_) => ApiClient(),
          dispose: (_, client) => client.dispose(),
        ),
        ProxyProvider<ApiClient, AppApiRepository>(
          update: (_, apiClient, __) => AppApiRepository(apiClient: apiClient),
        ),
        ChangeNotifierProxyProvider<AppApiRepository, ApiIntegrationController>(
          create: (_) => ApiIntegrationController(
            repository: AppApiRepository(apiClient: ApiClient()),
          ),
          update: (_, repository, previous) =>
              previous ?? ApiIntegrationController(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'Aarvik App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aarvik App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Center(
        child: Text('Welcome to Aarvik App'),
      ),
    );
  }
}