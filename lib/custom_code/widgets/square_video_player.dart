// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Imports you already have...
import 'dart:typed_data';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:image/image.dart' as img;

class SquareVideoPlayer extends StatefulWidget {
  const SquareVideoPlayer({
    super.key,
    required this.videoUrl,
    this.width,
    this.height,
  });

  final String videoUrl;
  final double? width;
  final double? height;

  // Fixed constants
  static const double borderRadius = 12;
  static const int thumbTimeMs = 1000; // ~1s frame
  static const int maxThumbWidth = 256; // compression size
  static const int jpgQuality = 60; // compression quality
  static const bool showPlayIcon = true;

  @override
  State<SquareVideoPlayer> createState() => _SquareVideoPlayerState();
}

class _SquareVideoPlayerState extends State<SquareVideoPlayer>
    with AutomaticKeepAliveClientMixin {
  static final Map<String, Uint8List> _memoryCache = {};
  Uint8List? _thumb;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _loadThumb();
  }

  Future<void> _loadThumb() async {
    final key = '${widget.videoUrl}-${SquareVideoPlayer.thumbTimeMs}'
        '-${SquareVideoPlayer.maxThumbWidth}-${SquareVideoPlayer.jpgQuality}';

    if (_memoryCache.containsKey(key)) {
      setState(() => _thumb = _memoryCache[key]);
      return;
    }

    try {
      // Generate initial thumbnail
      final raw = await VideoThumbnail.thumbnailData(
        video: widget.videoUrl,
        imageFormat: ImageFormat.JPEG,
        maxWidth: SquareVideoPlayer.maxThumbWidth,
        quality: SquareVideoPlayer.jpgQuality,
        timeMs: SquareVideoPlayer.thumbTimeMs,
      );

      if (!mounted) return;
      if (raw == null) {
        setState(() => _error = true);
        return;
      }

      // Ensure compression
      final decoded = img.decodeImage(raw);
      if (decoded == null) {
        setState(() => _error = true);
        return;
      }

      img.Image resized = decoded;
      if (decoded.width > SquareVideoPlayer.maxThumbWidth) {
        resized = img.copyResize(
          decoded,
          width: SquareVideoPlayer.maxThumbWidth,
        );
      }
      final compressed = img.encodeJpg(
        resized,
        quality: SquareVideoPlayer.jpgQuality,
      );
      final bytes = Uint8List.fromList(compressed);

      _memoryCache[key] = bytes;
      setState(() => _thumb = bytes);
    } catch (_) {
      if (mounted) setState(() => _error = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(SquareVideoPlayer.borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
      child: _error
          ? const _ErrorBox()
          : _thumb == null
              ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.memory(
                      _thumb!,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
                      filterQuality: FilterQuality.low,
                    ),
                    if (SquareVideoPlayer.showPlayIcon)
                      IgnorePointer(
                        child: Center(
                          child: Icon(
                            Icons.play_circle_fill,
                            size: 44,
                            color: Colors.white.withOpacity(0.85),
                          ),
                        ),
                      ),
                  ],
                ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      alignment: Alignment.center,
      child: const Icon(Icons.broken_image, color: Colors.white70, size: 28),
    );
  }
}
