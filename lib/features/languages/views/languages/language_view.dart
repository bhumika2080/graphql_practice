import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../../models/models.dart';

class LanguageView extends StatelessWidget {
  final String languageCode;

  const LanguageView({super.key, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    final String languageDetails = '''
    query Query(\$code: ID!) {
      language(code: \$code) {
        code
        name
        native
        rtl
      }
    }
    ''';
    return Scaffold(
      appBar: AppBar(
        title: Text(languageCode),
      ),
      body: Query(
          options: QueryOptions(
              document: gql(languageDetails),
              variables: {'code': languageCode},
              fetchPolicy: FetchPolicy.cacheAndNetwork),
          builder: (QueryResult queryResult,
              {VoidCallback? refetch, FetchMore? fetchMore}) {
            if (queryResult.hasException) {
              final exception = queryResult.exception.toString();
              return Text(exception);
            }
            if (queryResult.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            debugPrint('query result data: ${queryResult.data}');
            final language = Language.fromJson(queryResult.data!['language']);
            // final language = language[index];
            return SizedBox(
              width: double.infinity,
              child: Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 12,
                  children: [
                    Text('Name: ${language.name}'),
                    Text('Native: ${language.native}'),
                    Text('Rtl: ${language.rtl}'),
                    Text('Code: ${language.code}'),
                  ],
                ),
              ),
            );
          }),
    );
  }
}
