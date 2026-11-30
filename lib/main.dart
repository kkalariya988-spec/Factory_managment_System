import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/services/firebase_seed_service.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Custom error widget so that rendering/unhandled UI errors never cause a blank black screen
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber_rounded, size: 54, color: Colors.amber),
              const SizedBox(height: 12),
              const Text(
                'Something went wrong loading this screen.',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                details.exceptionAsString(),
                style: TextStyle(color: Colors.grey[700], fontSize: 13),
                textAlign: TextAlign.center,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  };

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    // Attempt seeding in background without blocking app startup
    FirebaseSeedService.seedDatabase().catchError((error) {
      debugPrint('Firestore seed error ignored: $error');
    });
  } catch (e, stack) {
    debugPrint('Firebase initialization failed: $e\n$stack');
  }

  runApp(const FactoryMonitoringApp());
}
