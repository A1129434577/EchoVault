import 'package:player_playback/player_playback.dart';
import 'package:echo_vault/features/playback/controllers/playback_coordinator.dart';

class PlaybackHttpTransport implements PlayerHttpClientInterface {
  @override
  Future<({String? error, String? url})> getFileUrl({required FileInfo fileInfo}) async {
    final urlInfo = await PlaybackCoordinator.instance.fetchMediaDetail(fileInfo);
    return urlInfo;
  }
}
