import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/mood_provider.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF6F2FF), Color(0xFFEFFFF8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        'Mood Tracker',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFF6A14DA),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _CurrentMoodCard(),
                      const SizedBox(height: 12),
                      Text(
                        'How are you feeling today?',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF6A14DA),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const _MoodGrid(),
                      const SizedBox(height: 16),
                      Text(
                        'Your mood selection is saved automatically.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: const _ShareButton(),
    );
  }
}

class _CurrentMoodCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mood = context.watch<MoodProvider>().currentMood;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3B0),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Currently feeling:',
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text(
            mood.emoji,
            style: const TextStyle(fontSize: 36),
          ),
          const SizedBox(height: 6),
          Text(
            mood.label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _MoodGrid extends StatelessWidget {
  const _MoodGrid();

  @override
  Widget build(BuildContext context) {
    final entries = MoodType.values;

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: entries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.95,
      ),
      itemBuilder: (context, index) {
        final mood = entries[index];
        return _MoodTile(mood: mood);
      },
    );
  }
}

class _MoodTile extends StatelessWidget {
  const _MoodTile({required this.mood});
  final MoodType mood;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MoodProvider>();
    final isSelected = provider.currentMood == mood;

    return InkWell(
      onTap: () => context.read<MoodProvider>().setMood(mood),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: mood.bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF6A14DA) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(mood.emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            Text(
              mood.label,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: const Color(0xFF6A14DA),
      icon: const Icon(Icons.share, color: Colors.white),
      label: const Text('Share', style: TextStyle(color: Colors.white)),
      onPressed: () async {
        final mood = context.read<MoodProvider>().currentMood;
        const String recipient = 'your@email.com'; // change to your address
        final Uri emailUri = Uri(
          scheme: 'mailto',
          path: recipient,
          queryParameters: <String, String>{
            'subject': 'Check out this Mood Tracker app',
            'body':
                "I'm currently feeling ${mood.emoji} ${mood.label}!\n\nGet the app here: https://example.com/app", // replace link
          },
        );

        if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
          // fallback to generic share if email app is unavailable
          Share.share("I'm currently feeling ${mood.emoji} ${mood.label}!");
        }
      },
    );
  }
}
