import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:provider/provider.dart';

import 'app.dart';

void main() async {
  await initHiveForFlutter();
  final HttpLink countriesLink =
      HttpLink('https://countries.trevorblades.com/graphql');
  ValueNotifier<GraphQLClient> countriesClient = ValueNotifier(GraphQLClient(
      link: countriesLink, cache: GraphQLCache(store: HiveStore())));

  final HttpLink usersLink = HttpLink('http://10.0.2.2:4000/graphql');
  final Link link = Link.from([
    ErrorLink(
      onException: (request, forward, exception) {
        debugPrint('GraphQL Exception: $exception');
        return forward(request);
      },
    ),
    usersLink,
  ]);

  final WebSocketLink userSubscriptionLink = WebSocketLink(
    'ws://10.0.2.2:4000/graphql',
    config: const SocketClientConfig(autoReconnect: true),
    subProtocol: GraphQLProtocol.graphqlTransportWs,
  );

  final Link webSocketLink = Link.split(
      (request) => request.isSubscription, userSubscriptionLink, link);

  ValueNotifier<GraphQLClient> usersClient = ValueNotifier(GraphQLClient(
      link: webSocketLink, cache: GraphQLCache(store: HiveStore())));

  Provider.debugCheckInvalidValueType = null;

  runApp(
    Provider<ValueNotifier<GraphQLClient>>.value(
      value: usersClient,
      child: MyApp(client: countriesClient),
    ),
  );
}
