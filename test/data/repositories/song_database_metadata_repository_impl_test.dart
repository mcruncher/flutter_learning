import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:worship_songs/data/repositories/song_database_metadata_repository_impl.dart';
import 'package:worship_songs/data/services/song_database_metadata_service.dart';
import 'package:worship_songs/domain/models/song_database_metadata.dart';

import 'song_database_metadata_repository_impl_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SongDatabaseMetadataService>()])
void main() {
  group("SongDatabaseMetadataRepositoryImplTest", () {
    late MockSongDatabaseMetadataService songDatabaseMetadataService;

    setUp(() {
      songDatabaseMetadataService = MockSongDatabaseMetadataService();
    });

    test("findAll", () async {
      // setup
      when(songDatabaseMetadataService.getSongDatabases()).thenAnswer(
            (realInvocation) async => [
          {
            'key': 'songs_tamil',
            'name': 'Tamil Worship Songs',
            'description': 'Tamil songs',
            'url': 'https://github.com/mcruncher/worshipsongs-db-dev',
            'language': 'Tamil',
            'openLpVersion': '2.4',
          },
        ],
      );

      var repository = SongDatabaseMetadataRepositoryImpl(songDatabaseMetadataService);

      // when
      var databases = await repository.findAll();

      // then
      expect(databases, [
        SongDatabaseMetadata(
          key: 'songs_tamil',
          name: 'Tamil Worship Songs',
          description: 'Tamil songs',
          url: 'https://github.com/mcruncher/worshipsongs-db-dev',
          language: 'Tamil',
          openLpVersion: '2.4',
        ),
      ]);
    });
  });
}