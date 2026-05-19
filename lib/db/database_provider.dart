import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/db/drift_database.dart';

part 'database_provider.g.dart';

@Riverpod(keepAlive: true)
XframeDatabase xframeDatabase(XframeDatabaseRef ref) {
  final db = XframeDatabase();
  ref.onDispose(db.close);
  return db;
}
