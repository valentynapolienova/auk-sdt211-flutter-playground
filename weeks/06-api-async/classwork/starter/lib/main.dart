import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'books_api.dart';
import 'books_cubit.dart';
import 'scenarios.dart';

void main() => runApp(const BooksApp());

class BooksApp extends StatelessWidget {
  const BooksApp({super.key, this.live = false});
  final bool live;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Books lab',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: const Color(0xFF6259E8)),
    home: BooksPage(live: live),
  );
}

class BooksPage extends StatefulWidget {
  const BooksPage({super.key, this.live = false});
  final bool live;
  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  Scenario scenario = Scenario.normal;
  late final http.Client client;
  late final BooksCubit cubit;
  @override
  void initState() {
    super.initState();
    client = widget.live ? http.Client() : scenarioClient(() => scenario);
    cubit = BooksCubit(BooksApi(client))..load();
  }

  @override
  void dispose() {
    cubit.close();
    client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Books lab')),
    body: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: BlocBuilder<BooksCubit, BooksState>(
          bloc: cubit,
          builder: (context, state) => ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                widget.live
                    ? 'Live API: Open Library'
                    : 'Controlled HTTP responses',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                widget.live
                    ? 'Up to five results for “frankenstein”. Internet required.'
                    : 'These classroom fixtures make no network request.',
              ),
              const SizedBox(height: 24),
              if (!widget.live)
                DropdownButtonFormField<Scenario>(
                  initialValue: scenario,
                  decoration: const InputDecoration(
                    labelText: 'Next response',
                    border: OutlineInputBorder(),
                  ),
                  items: Scenario.values
                      .map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(scenarioName(s)),
                        ),
                      )
                      .toList(),
                  onChanged: state.busy
                      ? null
                      : (s) => setState(() => scenario = s!),
                ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: state.busy ? null : () => cubit.load(),
                    child: Text(
                      state.status == LoadStatus.failure
                          ? 'Retry'
                          : 'Load books',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (state.busy) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 8),
                Text(
                  state.books.isEmpty ? 'Loading books…' : 'Refreshing books…',
                ),
              ],
              if (state.status == LoadStatus.failure) ...[
                Text(
                  state.message!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                if (state.books.isNotEmpty)
                  const Text(
                    'Showing previously loaded books. They may be out of date.',
                  ),
              ],
              if (state.status == LoadStatus.ready && state.books.isEmpty)
                // TODO 3: Give a successful empty result a visible explanation.
                const SizedBox.shrink(),
              const SizedBox(height: 16),
              for (final book in state.books)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(book.title),
                  subtitle: Text('Work key: ${book.id}'),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
