import 'package:material_ui/material_ui.dart';

class MotionLab extends StatefulWidget {
  const MotionLab({super.key});

  @override
  State<MotionLab> createState() => _MotionLabState();
}

class _MotionLabState extends State<MotionLab>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  bool reuseChild = false;
  bool reduceMotion = false;
  int panelBuilds = 0;
  String report = 'Choose a version and play the animation.';

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => report = 'Panel builds during playback: $panelBuilds');
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion && controller.isAnimating) {
      controller.stop();
      report = 'Motion reduced. The event information stays available.';
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void play() {
    panelBuilds = 0;
    if (reduceMotion) {
      setState(
        () => report = 'Motion reduced. The event information stays available.',
      );
      return;
    }
    controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const Text('Move the same event summary. Compare how much work repeats.'),
      SwitchListTile(
        title: const Text('Reuse the unchanged child'),
        value: reuseChild,
        onChanged: (value) {
          controller.stop();
          setState(() {
            reuseChild = value;
            report = 'Version changed. Play to record a new build count.';
          });
        },
      ),
      FilledButton(onPressed: play, child: const Text('Play animation')),
      const SizedBox(height: 12),
      Text(report, key: const ValueKey('build-report')),
      const SizedBox(height: 24),
      AnimatedBuilder(
        animation: controller,
        // TODO 2: Make the enabled switch reuse the unchanged SummaryPanel.
        child: null,
        builder: (context, child) => Transform.translate(
          offset: Offset(
            0,
            reduceMotion
                ? 0
                : -18 * Curves.easeInOut.transform(controller.value),
          ),
          child: child ?? SummaryPanel(onBuild: () => panelBuilds++),
        ),
      ),
      const SizedBox(height: 24),
      const Text(
        'The count is teaching instrumentation, not a frame-time measurement. '
        'Use a profile trace to decide whether this change improves smoothness on your target.',
      ),
    ],
  );
}

class SummaryPanel extends StatelessWidget {
  const SummaryPanel({required this.onBuild, super.key});
  final VoidCallback onBuild;

  @override
  Widget build(BuildContext context) {
    onBuild();
    // Deliberately repeated data preparation makes the rebuild cost visible.
    final entries = List.generate(5000, (i) => 'Campus event ${5000 - i}')
      ..sort();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Campus film night',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Text('Friday, 18:00. Student lounge.'),
            const SizedBox(height: 12),
            for (final entry in entries.take(8)) Text(entry),
          ],
        ),
      ),
    );
  }
}
