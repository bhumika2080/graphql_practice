import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'features/languages/views/views.dart';

class MyApp extends StatelessWidget {
  final ValueNotifier<GraphQLClient> client;

  const MyApp({
    super.key,
    required this.client,
  });

  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: client,
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const LanguagesView(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}
