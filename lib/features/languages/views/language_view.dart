import 'package:flutter/material.dart';
import 'package:graphql_countries/graphql/country/operations/query/language_details.graphql.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class LanguageView extends StatelessWidget {
  final String languageCode;

  const LanguageView({super.key, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(languageCode),
      ),
      body: Query$GetLanguageDetails$Widget(
          options: Options$Query$GetLanguageDetails(
              variables: Variables$Query$GetLanguageDetails(code: languageCode),
              fetchPolicy: FetchPolicy.cacheAndNetwork),
          builder: (QueryResult<Query$GetLanguageDetails> queryResult,
              {VoidCallback? refetch, FetchMore? fetchMore}) {
            if (queryResult.hasException) {
              final exception = queryResult.exception.toString();
              return Text(exception);
            }
            if (queryResult.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            debugPrint('query result data: ${queryResult.parsedData}');
            final language = queryResult.parsedData!.language!;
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
