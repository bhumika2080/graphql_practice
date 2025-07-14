import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'app.dart';

void main() async{
  await initHiveForFlutter();
  final HttpLink httpLink = HttpLink('https://countries.trevorblades.com/graphql');

  ValueNotifier<GraphQLClient> client = ValueNotifier(GraphQLClient(link: httpLink, cache: GraphQLCache(store: HiveStore())));
  runApp(MyApp(client: client));
}
