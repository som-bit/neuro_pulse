import 'package:drift/drift.dart';

/// 1. The "Knowledge" (RAG Source)
/// Stores the actual text content that the AI will read.
class MedicalGuidelines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get content => text()(); // The actual text chunk (e.g., "Dosage for Malaria...")
  TextColumn get source => text()();  // e.g., "WHO Guidelines 2025"
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// 2. The "Patient" (Transactional Data)
/// Standard offline-first patient data.
class PatientRecords extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get name => text()();
  IntColumn get age => integer()();
  TextColumn get primaryComplaint => text().nullable()();
  DateTimeColumn get lastVisit => dateTime().nullable()();
  
  @override
  Set<Column> get primaryKey => {id};
}