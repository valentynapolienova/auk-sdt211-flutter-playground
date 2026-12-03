import 'package:material_ui/material_ui.dart';

void main() => runApp(const EventLab());

enum Layout {
  rows('Compact rows'),
  cards('Event cards'),
  timeline('Timeline');

  const Layout(this.label);
  final String label;
}

class Event {
  const Event(this.name, this.start, this.end, this.room);

  final String name;
  final String start;
  final String end;
  final String room;

  String get time => '$start–$end';
}

const events = [
  Event('Poetry Reading', '15:45', '16:30', 'Common Room'),
  Event('Sketch Jam', '16:10', '16:50', 'Art Studio'),
  Event('Film Talk', '16:30', '17:15', 'Screening Room'),
];

class EventLab extends StatelessWidget {
  const EventLab({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Which event fits?',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF345A72)),
      home: const PrototypePicker(),
    );
  }
}

class PrototypePicker extends StatelessWidget {
  const PrototypePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Which event fits?')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Choose a prototype'),
          const SizedBox(height: 12),
          for (final layout in Layout.values)
            Card(
              child: ListTile(
                title: Text(layout.label),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => EventList(layout: layout),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class EventList extends StatefulWidget {
  const EventList({super.key, required this.layout});
  final Layout layout;

  @override
  State<EventList> createState() => _EventListState();
}

class _EventListState extends State<EventList> {
  final saved = <Event>{};

  void toggle(Event event) {
    setState(() {
      if (!saved.remove(event)) saved.add(event);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Campus events')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text('Today', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 16),
              for (final event in events) eventTile(event, theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget eventTile(Event event, ThemeData theme) {
    final isSaved = saved.contains(event);
    final icon = Icon(isSaved ? Icons.bookmark : Icons.bookmark_border);
    final iconButton = IconButton(
      tooltip: isSaved
          ? 'Remove ${event.name} from saved'
          : 'Save ${event.name}',
      icon: icon,
      onPressed: () => toggle(event),
    );
    switch (widget.layout) {
      case Layout.rows:
        return Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(event.name),
              subtitle: Text('${event.time}\n${event.room}'),
              trailing: iconButton,
            ),
            const Divider(height: 1),
          ],
        );
      case Layout.cards:
        return Card(
          color: theme.colorScheme.secondaryContainer,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.name, style: theme.textTheme.titleLarge),
                Text(event.room),
                const SizedBox(height: 8),
                Text(event.time, style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => toggle(event),
                  icon: icon,
                  label: Text(isSaved ? 'Saved' : 'Save'),
                ),
              ],
            ),
          ),
        );
      case Layout.timeline:
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(event.start, style: theme.textTheme.titleMedium),
              const SizedBox(width: 10),
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(
                        width: 3,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.name, style: theme.textTheme.titleMedium),
                        Text('Until ${event.end}'),
                        Text(event.room),
                      ],
                    ),
                  ),
                ),
              ),
              iconButton,
            ],
          ),
        );
    }
  }
}
