import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../controllers/audio_controller.dart';

class AudioPlayerWidget extends StatelessWidget {
  final String audioUrl;
  final String contentId;
  final Color accentColor;

  const AudioPlayerWidget({
    super.key,
    required this.audioUrl,
    required this.contentId,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AudioController>(
      builder: (context, audioController, child) {
        final isCurrentContent = audioController.currentContentId == contentId;
        final isPlaying =
            isCurrentContent && audioController.playbackState == PlaybackState.playing;
        final isLoading =
            isCurrentContent && audioController.playbackState == PlaybackState.loading;
        final hasError =
            isCurrentContent && audioController.playbackState == PlaybackState.error;

        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: 0.2),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              if (hasError) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          audioController.errorMessage ?? 'Playback error',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          audioController.clearError();
                          audioController.play(audioUrl, contentId);
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (isCurrentContent && !hasError) ...[
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: accentColor,
                    inactiveTrackColor: accentColor.withValues(alpha: 0.2),
                    thumbColor: accentColor,
                    overlayColor: accentColor.withValues(alpha: 0.2),
                    trackHeight: 6,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 8,
                    ),
                  ),
                  child: Slider(
                    value: audioController.position.inMilliseconds.toDouble(),
                    max: audioController.duration.inMilliseconds.toDouble() > 0
                        ? audioController.duration.inMilliseconds.toDouble()
                        : 1,
                    onChanged: (value) {
                      audioController.seek(
                        Duration(milliseconds: value.toInt()),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(audioController.position),
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        _formatDuration(audioController.duration),
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildControlButton(
                    icon: Icons.replay_10_rounded,
                    size: 50,
                    color: accentColor.withValues(alpha: 0.2),
                    iconColor: accentColor,
                    onTap: () {
                      if (isCurrentContent) {
                        final newPosition = audioController.position -
                            const Duration(seconds: 10);
                        audioController.seek(
                          newPosition.isNegative ? Duration.zero : newPosition,
                        );
                      }
                    },
                  ),
                  const SizedBox(width: 20),
                  _buildControlButton(
                    icon: isLoading
                        ? Icons.hourglass_empty
                        : isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                    size: 80,
                    color: accentColor,
                    iconColor: Colors.white,
                    iconSize: 40,
                    isLoading: isLoading,
                    onTap: () {
                      if (isLoading) return;
                      if (isPlaying) {
                        audioController.pause();
                      } else if (isCurrentContent) {
                        audioController.resume();
                      } else {
                        audioController.play(audioUrl, contentId);
                      }
                    },
                  ).animate(target: isPlaying ? 1 : 0).scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.05, 1.05),
                        duration: 300.ms,
                      ),
                  const SizedBox(width: 20),
                  _buildControlButton(
                    icon: Icons.forward_10_rounded,
                    size: 50,
                    color: accentColor.withValues(alpha: 0.2),
                    iconColor: accentColor,
                    onTap: () {
                      if (isCurrentContent) {
                        final newPosition = audioController.position +
                            const Duration(seconds: 10);
                        if (newPosition < audioController.duration) {
                          audioController.seek(newPosition);
                        }
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSmallButton(
                    icon: Icons.replay_rounded,
                    label: 'Replay',
                    color: accentColor,
                    onTap: () {
                      if (isCurrentContent) {
                        audioController.replay();
                      } else {
                        audioController.play(audioUrl, contentId);
                      }
                    },
                  ),
                  const SizedBox(width: 30),
                  _buildSmallButton(
                    icon: Icons.stop_rounded,
                    label: 'Stop',
                    color: Colors.grey,
                    onTap: () {
                      if (isCurrentContent) {
                        audioController.stop();
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required double size,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
    double iconSize = 24,
    bool isLoading = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: iconColor,
                  ),
                )
              : Icon(
                  icon,
                  size: iconSize,
                  color: iconColor,
                ),
        ),
      ),
    );
  }

  Widget _buildSmallButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}