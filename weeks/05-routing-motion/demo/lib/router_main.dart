import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

void main() => runApp(RouterApp());

GoRouter makeRouter({String? initialLocation}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    GoRoute(path: '/', redirect: (_, _) => '/events'),
    GoRoute(
      path: '/events',
      builder: (_, _) => const RouteList(),
      routes: [
        GoRoute(
          path: ':id',
          pageBuilder: (context, state) {
            final id = state.pathParameters['id'];
            final reduceMotion = MediaQuery.disableAnimationsOf(context);
            return CustomTransitionPage<void>(
              key: state.pageKey,
              transitionDuration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              reverseTransitionDuration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              child: RouteDetail(found: id == 'film'),
              transitionsBuilder: (_, animation, secondaryAnimation, child) =>
                  FadeTransition(opacity: animation, child: child),
            );
          },
        ),
      ],
    ),
  ],
  errorBuilder: (_, _) => const RouteDetail(found: false),
);

class RouterApp extends StatelessWidget {
  RouterApp({super.key, GoRouter? router}) : router = router ?? makeRouter();
  final GoRouter router;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'URL routing lab',
    routerConfig: router,
    theme: ThemeData(colorSchemeSeed: const Color(0xFF604189)),
  );
}

class RouteList extends StatelessWidget {
  const RouteList({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Events')),
    body: ListTile(
      title: const Text('Campus film night'),
      subtitle: const Text('Open /events/film, then refresh the browser.'),
      onTap: () => context.go('/events/film'),
    ),
  );
}

class RouteDetail extends StatelessWidget {
  const RouteDetail({required this.found, super.key});
  final bool found;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(found ? 'Campus film night' : 'Event not found'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            found
                ? 'Friday, 18:00. Student lounge.'
                : 'This event ID is unavailable.',
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.go('/events'),
            child: const Text('All events'),
          ),
        ],
      ),
    ),
  );
}
