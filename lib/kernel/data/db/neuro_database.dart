import 'dart:ffi';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart'; // Required for the Database class
import 'package:sqlite3/open.dart'; // Required to override the FFI path
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart'; // Required for the Android workaround!

import 'tables.dart';

part 'neuro_database.g.dart';

// FFI Typedefs
typedef SqliteEnableLoadExtensionNative = Int32 Function(Pointer<Void>, Int32);
typedef SqliteEnableLoadExtensionDart = int Function(Pointer<Void>, int);

@DriftDatabase(tables: [MedicalGuidelines, PatientRecords])
class NeuroDatabase extends _$NeuroDatabase {
  NeuroDatabase() : super(_openConnection());
  NeuroDatabase.forTesting(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await customStatement('''
        CREATE VIRTUAL TABLE vector_store USING vec0(
          embedding float[768]
        );
      ''');
      print('🧠 NeuroDatabase: Vector Store (768d) created successfully.');
    },
  );

  static void setupVectorExtension(Database database) {
    _loadVectorExtension(database);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    // THE NUCLEAR OPTION FOR ANDROID
    if (Platform.isAndroid) {
      // This official workaround extracts the hidden libsqlite3.so from the APK
      // and explicitly overrides the FFI linker to use it.
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();

      // We also define a fallback just in case the linker needs an explicit nudge
      open.overrideFor(OperatingSystem.android, () {
        return DynamicLibrary.open('libsqlite3.so');
      });
    } else if (Platform.isMacOS) {
      final paths = [
        '/opt/homebrew/opt/sqlite/lib/libsqlite3.dylib',
        '/usr/local/opt/sqlite/lib/libsqlite3.dylib',
      ];
      for (final path in paths) {
        if (File(path).existsSync()) {
          open.overrideFor(
            OperatingSystem.macOS,
            () => DynamicLibrary.open(path),
          );
          break;
        }
      }
    }

    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'neuro_pulse.sqlite'));

    return NativeDatabase(
      file,
      setup: (database) {
        _loadVectorExtension(database);
      },
    );
  });
}

void _loadVectorExtension(Database database) {
  try {
    // THE FIX: Drop the '.so' for Android because SQLite appends it automatically!
    final String libName = Platform.isAndroid
        ? 'libsqlite_vec'
        : 'libsqlite_vec.dylib';

    final dylib = Platform.isMacOS
        ? DynamicLibrary.open('/opt/homebrew/opt/sqlite/lib/libsqlite3.dylib')
        : DynamicLibrary.open('libsqlite3.so');

    final enableLoadExtension = dylib
        .lookupFunction<
          SqliteEnableLoadExtensionNative,
          SqliteEnableLoadExtensionDart
        >('sqlite3_enable_load_extension');

    enableLoadExtension(database.handle.cast<Void>(), 1);

    database.execute("SELECT load_extension('$libName', 'sqlite3_vec_init');");
    print(
      '✅ Neuro-Kernel: Vector extension loaded on ${Platform.operatingSystem}',
    );
  } catch (e) {
    print('❌ Neuro-Kernel: Extension Load Error: $e');
  }
}
