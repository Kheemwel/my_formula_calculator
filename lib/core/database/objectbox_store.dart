import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:my_formula_calculator/objectbox.g.dart';

class ObjectBoxStore {
  late final Store store;

  ObjectBoxStore._create(this.store);

  static Future<ObjectBoxStore> create() async {
    final supportDir = await getApplicationSupportDirectory();
    final storeDir = p.join(supportDir.path, "objectbox_db");

    // Ensure directory exists
    Directory(storeDir).createSync(recursive: true);

    if (Store.isOpen(storeDir)) {
      final store = Store.attach(getObjectBoxModel(), storeDir);
      return ObjectBoxStore._create(store);
    }

    final store = await openStore(directory: storeDir);
    return ObjectBoxStore._create(store);
  }
}
