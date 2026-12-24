/// The LiveKit room where Lina's video face arrives (face_session.dart).  Only
/// receives: the phone publishes nothing to it, so no camera or microphone is
/// used here.  Remote audio is played by LiveKit as soon as it is subscribed.
///
/// Runs only on a phone (WebRTC and LiveKit's native code); listed in
/// tools/check_coverage.py FILE_EXCEPTIONS.  Everything it decides lives in
/// FaceSession, which is tested with a fake room.
library;

import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:material_ui/material_ui.dart';

import 'face_session.dart';

class LiveKitFaceRoom implements FaceRoom {
  /// The face's video, once it arrives.
  final video = ValueNotifier<lk.VideoTrack?>(null);

  lk.Room? _room;
  lk.EventsListener<lk.RoomEvent>? _events;

  @override
  Future<void> join(
    String url,
    String token, {
    required VoidCallback onVideo,
    required VoidCallback onLeft,
  }) async {
    await leave();
    // As Simli's own client joins: no adaptive stream (the face is shown
    // whole), dynacast on.
    final room = lk.Room(
      roomOptions: const lk.RoomOptions(adaptiveStream: false, dynacast: true),
    );
    _room = room;
    _events = room.createListener()
      ..on<lk.TrackSubscribedEvent>((e) {
        final track = e.track;
        if (track is lk.VideoTrack) {
          video.value = track;
          onVideo();
        }
      })
      ..on<lk.RoomDisconnectedEvent>((_) => onLeft());
    await room.connect(url, token);
  }

  @override
  Future<void> leave() async {
    video.value = null;
    final events = _events;
    final room = _room;
    _events = null;
    _room = null;
    await events?.dispose();
    await room?.disconnect();
    await room?.dispose();
  }
}

/// Shows the face's video, filling its square.
class FaceVideo extends StatelessWidget {
  const FaceVideo({super.key, required this.room, required this.placeholder});

  final LiveKitFaceRoom room;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: room.video,
    builder: (context, track, _) => track == null
        ? placeholder
        : lk.VideoTrackRenderer(track, fit: lk.VideoViewFit.cover),
  );
}
