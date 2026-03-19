import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const obsidian = Color(0xFF0E0E12);
    const surface = Color(0xFF181A22);
    const primary = Color(0xFFFFC857);
    const secondary = Color(0xFF7A90B8);
    const tertiary = Color(0xFF9B7BEA);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: obsidian,
        colorScheme: const ColorScheme.dark(
          primary: primary,
          secondary: secondary,
          tertiary: tertiary,
          surface: surface,
        ),
        cardTheme: const CardThemeData(
          color: surface,
          surfaceTintColor: Colors.white10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      ),
      home: const CardDemoPage(),
    );
  }
}

class CardDemoPage extends StatefulWidget {
  const CardDemoPage({super.key});

  @override
  State<CardDemoPage> createState() => _CardDemoPageState();
}

class _CardDemoPageState extends State<CardDemoPage> {
  static const _flashWord = 'serendipity';
  bool _knownWord = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Language Card Widget Showcase'),
        centerTitle: false,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0E0E12), Color(0xFF121620), Color(0xFF0A0C12)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _SectionTitle(
              title: 'Vocabulary Flash Card',
              subtitle:
                  'Tap to flip between word details and translation practice.',
              accent: scheme.primary,
            ),
            FlashVocabularyCard(
              known: _knownWord,
              onAgain: () => setState(() => _knownWord = false),
              onGotIt: () => setState(() => _knownWord = true),
            ),
            const SizedBox(height: 24),
            _SectionTitle(
              title: 'Word Of The Day',
              subtitle: 'Hero card with decorative accents and action chips.',
              accent: scheme.tertiary,
            ),
            WordOfDayCard(word: _flashWord),
            const SizedBox(height: 24),
            _SectionTitle(
              title: 'Course Progress Cards',
              subtitle: 'Three language tracks with individualized shadows.',
              accent: scheme.secondary,
            ),
            const CourseProgressList(),
            const SizedBox(height: 24),
            _SectionTitle(
              title: 'Horizontal Word Card',
              subtitle: 'Split layout with language panel and like action.',
              accent: scheme.primary,
            ),
            const HorizontalWordCard(),
            const SizedBox(height: 24),
            _SectionTitle(
              title: 'Elevation Showcase',
              subtitle: 'Material elevations from dp0 to dp24 with tinting.',
              accent: scheme.tertiary,
            ),
            const ElevationShowcaseGrid(),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: accent,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class FlashVocabularyCard extends StatefulWidget {
  const FlashVocabularyCard({
    super.key,
    required this.known,
    required this.onAgain,
    required this.onGotIt,
  });

  final bool known;
  final VoidCallback onAgain;
  final VoidCallback onGotIt;

  @override
  State<FlashVocabularyCard> createState() => _FlashVocabularyCardState();
}

class _FlashVocabularyCardState extends State<FlashVocabularyCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );

  bool _frontVisible = true;

  void _toggleFlip() {
    if (_frontVisible) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => _frontVisible = !_frontVisible);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: _toggleFlip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * math.pi;
          final showFront = angle <= math.pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: showFront
                ? _flashFront(scheme)
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _flashBack(scheme),
                  ),
          );
        },
      ),
    );
  }

  Widget _flashFront(ColorScheme scheme) {
    return Card(
      elevation: 12,
      shadowColor: scheme.primary.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'ENGLISH',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.3,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
                const Spacer(),
                Icon(
                  _frontVisible ? Icons.touch_app : Icons.flip,
                  color: scheme.primary,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'serendipity',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '/ˌser.ənˈdɪp.ə.ti/',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: List.generate(
                5,
                (index) => Icon(
                  index < 3 ? Icons.star_rounded : Icons.star_border_rounded,
                  color: scheme.primary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _flashBack(ColorScheme scheme) {
    return Card(
      elevation: 12,
      shadowColor: scheme.tertiary.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Spanish Translation',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.2,
                color: Colors.white.withValues(alpha: 0.76),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'casualidad afortunada',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              '"Meeting my mentor by chance was pure serendipity."',
              style: TextStyle(
                fontSize: 15,
                height: 1.35,
                color: Colors.white.withValues(alpha: 0.88),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                OutlinedButton(
                  onPressed: widget.onAgain,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: scheme.secondary),
                  ),
                  child: const Text('Again'),
                ),
                const SizedBox(width: 10),
                FilledButton(
                  onPressed: widget.onGotIt,
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        widget.known ? Colors.green.shade500 : scheme.primary,
                    foregroundColor: Colors.black,
                  ),
                  child: Text(widget.known ? 'Got it!' : 'Got it'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class WordOfDayCard extends StatefulWidget {
  const WordOfDayCard({super.key, required this.word});

  final String word;

  @override
  State<WordOfDayCard> createState() => _WordOfDayCardState();
}

class _WordOfDayCardState extends State<WordOfDayCard> {
  bool _addedToDeck = false;

  void _handleShare() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing "${widget.word}"...')),
    );
  }

  void _handleAddToDeck() {
    setState(() => _addedToDeck = !_addedToDeck);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_addedToDeck ? 'Added to deck!' : 'Removed from deck'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 16,
      shadowColor: scheme.tertiary.withValues(alpha: 0.5),
      child: Stack(
        children: [
          Positioned(
            right: -28,
            top: -26,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.tertiary.withValues(alpha: 0.22),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WORD OF THE DAY',
                  style: TextStyle(
                    letterSpacing: 1.4,
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.word,
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'A fortunate discovery made by accident.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  children: [
                    ActionChip(
                      avatar: const Icon(Icons.share, size: 16),
                      label: const Text('Share'),
                      backgroundColor: scheme.secondary.withValues(alpha: 0.25),
                      side: BorderSide.none,
                      onPressed: _handleShare,
                    ),
                    ActionChip(
                      avatar: Icon(
                        _addedToDeck ? Icons.check_circle : Icons.add_circle_outline,
                        size: 16,
                      ),
                      label: Text(_addedToDeck ? 'In deck' : 'Add to deck'),
                      backgroundColor: _addedToDeck
                          ? Colors.green.withValues(alpha: 0.3)
                          : scheme.tertiary.withValues(alpha: 0.24),
                      side: BorderSide.none,
                      onPressed: _handleAddToDeck,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CourseProgressList extends StatelessWidget {
  const CourseProgressList({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final courses = [
      ('Japanese Essentials', 0.72, const Color(0xFFFFC857), 23),
      ('German Conversation', 0.46, const Color(0xFF7A90B8), 14),
      ('Italian Stories', 0.88, const Color(0xFF9B7BEA), 31),
    ];

    return Column(
      children: courses
          .map(
            (course) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Opening ${course.$1}...')),
                  );
                },
                borderRadius: BorderRadius.circular(20),
                child: Card(
                  elevation: 10,
                  shadowColor: course.$3.withValues(alpha: 0.42),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                course.$1,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Text(
                              '${(course.$2 * 100).round()}%',
                              style: TextStyle(color: scheme.primary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: course.$2,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(99),
                          backgroundColor: Colors.white12,
                          color: course.$3,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${course.$4} lessons completed',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.78),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class HorizontalWordCard extends StatefulWidget {
  const HorizontalWordCard({super.key});

  @override
  State<HorizontalWordCard> createState() => _HorizontalWordCardState();
}

class _HorizontalWordCardState extends State<HorizontalWordCard> {
  bool liked = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 12,
      shadowColor: scheme.secondary.withValues(alpha: 0.44),
      child: SizedBox(
        height: 130,
        child: Row(
          children: [
            Container(
              width: 110,
              decoration: BoxDecoration(
                color: scheme.secondary.withValues(alpha: 0.35),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🇩🇪', style: TextStyle(fontSize: 30)),
                  SizedBox(height: 6),
                  Text('German'),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Fernweh',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => setState(() => liked = !liked),
                          icon: Icon(
                            liked ? Icons.favorite : Icons.favorite_border,
                            color: liked ? Colors.redAccent : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Longing for distant places; a travel ache.',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.84)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ElevationShowcaseGrid extends StatelessWidget {
  const ElevationShowcaseGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final elevations = [0.0, 1.0, 3.0, 6.0, 12.0, 24.0];
    final scheme = Theme.of(context).colorScheme;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: elevations.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final elevation = elevations[index];
        final tintOpacity = 0.06 + (index * 0.05);
        return Card(
          elevation: elevation,
          surfaceTintColor: scheme.primary.withValues(alpha: tintOpacity),
          shadowColor: scheme.primary.withValues(alpha: 0.32),
          child: Center(
            child: Text(
              'dp${elevation.toInt()}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
        );
      },
    );
  }
}
