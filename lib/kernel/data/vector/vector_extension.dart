import 'dart:ffi';
import 'package:sqlite3/open.dart';

/// Registers the sqlite-vec extension with the sqlite3 engine.
/// This must be called BEFORE opening the Drift database.
void setupSqliteVec() {
  open.overrideFor(OperatingSystem.macOS, _openOnMac);
  // We will add Android/iOS overrides here later in Phase 1
}

DynamicLibrary _openOnMac() {
  // For development (running `flutter run -d macos`), we load from the local path.
  // In production, this needs to be bundled in the App Bundle.
  final libraryPath = 'sqlite_vec_lib/libsqlite_vec.dylib'; 
  
  try {
    final library = DynamicLibrary.open(libraryPath);
    print("✅ sqlite-vec loaded successfully.");
    return library;
  } catch (e) {
    print("❌ Failed to load sqlite-vec: $e");
    // Fallback to system sqlite if extension fails, but vector search won't work
    return DynamicLibrary.open('/usr/lib/libsqlite3.dylib');
  }
}