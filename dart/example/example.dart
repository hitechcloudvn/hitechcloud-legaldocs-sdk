// Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_legaldocs/hitechcloud_legaldocs.dart';

Future<void> main() async {
  final client = Legaldocs();
  try {
    final result = await client.documents.listDocuments();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
