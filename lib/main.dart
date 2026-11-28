import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/services/firebase_seed_service.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Seeds sample factory data (machines, inventory, CNC plans, alerts, metrics) once into Firestore
  await FirebaseSeedService.seedDatabase();

  runApp(const FactoryMonitoringApp());
}
