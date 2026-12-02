import 'package:flutter_test/flutter_test.dart';
import 'package:worship_songs/data/services/song_database_metadata_service_impl.dart';

void main() {
  group("SongDatabaseMetadataServiceImplTest", () {
    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
    });

    test("getSongDatabases", () async {
      // setup
      var service = SongDatabaseMetadataServiceImpl();

      // when
      var databases = await service.getSongDatabases();

      // then
      expect(databases, isNotEmpty);
      expect(databases.first, isA<Map<String, dynamic>>());
    });
  });
}