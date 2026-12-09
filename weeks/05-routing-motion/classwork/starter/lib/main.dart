import 'package:material_ui/material_ui.dart';

import 'motion_lab.dart';

void main() => runApp(const CampusApp());

class CampusApp extends StatelessWidget {
  const CampusApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Routes and motion',
    theme: ThemeData(colorSchemeSeed: const Color(0xFF604189)),
    home: const CampusHome(),
  );
}

class CampusHome extends StatefulWidget {
  const CampusHome({super.key});

  @override
  State<CampusHome> createState() => _CampusHomeState();
}

class _CampusHomeState extends State<CampusHome> {
  int destination = 0;
  bool saved = false;

  Future<void> openEvent() async {
    final result = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => const EventPage()));
    if (!mounted || result != true) return;
    setState(() => saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final pages = IndexedStack(
      index: destination,
      children: [
        ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('Pick an event, save it, then return to the list.'),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Campus film night'),
              subtitle: Text(saved ? 'Saved to your list' : 'Friday, 18:00'),
              trailing: Icon(saved ? Icons.bookmark : Icons.chevron_right),
              onTap: openEvent,
            ),
          ],
        ),
        TickerMode(enabled: destination == 1, child: const MotionLab()),
      ],
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Routes and motion')),
      body: Row(
        children: [
          if (wide)
            NavigationRail(
              selectedIndex: destination,
              onDestinationSelected: (value) =>
                  setState(() => destination = value),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.event),
                  label: Text('Events'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.speed),
                  label: Text('Motion lab'),
                ),
              ],
            ),
          Expanded(child: pages),
        ],
      ),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: destination,
              onDestinationSelected: (value) =>
                  setState(() => destination = value),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.event), label: 'Events'),
                NavigationDestination(
                  icon: Icon(Icons.speed),
                  label: 'Motion lab',
                ),
              ],
            ),
    );
  }
}

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  bool showDetails = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Campus film night')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Friday, 18:00. Student lounge.'),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => setState(() => showDetails = !showDetails),
            child: Text(showDetails ? 'Hide details' : 'Show details'),
          ),
          AnimatedSwitcher(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 220),
            child: Text(
              showDetails
                  ? 'Bring a friend. Doors open at 17:45.'
                  : 'Details are hidden.',
              // Optional: What identifies this as a different switcher child?
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            // TODO 1: Return a result that the existing list can use.
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Save and return'),
          ),
        ],
      ),
    );
  }
}
