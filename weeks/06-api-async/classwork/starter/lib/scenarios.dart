import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

enum Scenario { normal, slow, empty, serverError, malformed, offline, timeout }

String scenarioName(Scenario value) => switch (value) {
  Scenario.normal => 'Normal',
  Scenario.slow => 'Slow (3 seconds)',
  Scenario.empty => 'Empty results',
  Scenario.serverError => 'HTTP 503',
  Scenario.malformed => 'Wrong JSON field type',
  Scenario.offline => 'Connection failure',
  Scenario.timeout => 'Timeout (8 seconds)',
};

http.Client scenarioClient(Scenario Function() selected) =>
    MockClient((request) async {
      final scenario = selected();
      final delay = switch (scenario) {
        Scenario.slow => const Duration(seconds: 3),
        Scenario.timeout => const Duration(seconds: 9),
        _ => const Duration(milliseconds: 400),
      };
      await Future<void>.delayed(delay);
      if (scenario == Scenario.offline)
        throw http.ClientException('Simulated connection failure');
      if (scenario == Scenario.serverError)
        return http.Response('Unavailable', 503);
      final books = switch (scenario) {
        Scenario.empty => <Object>[],
        Scenario.malformed => <Object>[
          {'key': 84, 'title': 'Frankenstein'},
        ],
        _ => <Object>[
          {
            'key': '/works/OL450063W',
            'title': 'Frankenstein; Or, The Modern Prometheus',
          },
          {
            'key': '/works/classroom-example',
            'title': 'A classroom reading companion',
          },
        ],
      };
      return http.Response(
        jsonEncode({'docs': books}),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });
