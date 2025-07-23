import 'package:flutter/material.dart';
import 'package:graphql_countries/features/users/users.dart';
import 'package:graphql_countries/graphql/country/operations/query/country_languages.graphql.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'language_view.dart';

class LanguagesView extends StatefulWidget {
  const LanguagesView({super.key, required this.title});

  final String title;

  @override
  State<LanguagesView> createState() => _LanguagesViewState();
}

class _LanguagesViewState extends State<LanguagesView> {
  final TextEditingController _countryCodeController = TextEditingController();

  @override
  void dispose() {
    _countryCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => UsersView())),
              icon: Icon(Icons.person))
        ],
      ),
      body: Query$GetCountryLanguages$Widget(
          options: Options$Query$GetCountryLanguages(
            variables: Variables$Query$GetCountryLanguages(
                code: _countryCodeController.text.toUpperCase()),
            fetchPolicy: FetchPolicy.networkOnly,
          ),
          builder: (QueryResult<Query$GetCountryLanguages> result,
              {VoidCallback? refetch, FetchMore? fetchMore}) {
            if (result.hasException) {
              final exception = result.exception.toString();
              debugPrint('this is the exception == $exception');
              return Text(exception);
            }
            if (result.isLoading) {
              return Center(child: const Text('Loading'));
            }

            final parsedLanguages = result.parsedData;
            List? languages = parsedLanguages?.country?.languages;

            debugPrint(
                'this is the printed lang: ${languages?.map((lang) => lang.toJson()).toList()}');

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _countryCodeController,
                  maxLength: 2,
                  decoration: InputDecoration(
                    hintText: 'US/NP/CA/CH/ZA/IN/BE/FI/SG',
                  ),
                ),
                (languages == null || languages.isEmpty)
                    ? Center(child: Text('No languages for this country'))
                    : Expanded(
                        child: ListView.builder(
                            itemCount: languages.length,
                            itemBuilder: (context, index) {
                              final language = languages[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 0),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => LanguageView(
                                                languageCode: language.code)));
                                  },
                                  child: Card(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: 5,
                                      children: [
                                        Text('Code: ${language.code ?? 'N/A'}'),
                                        Text(
                                            'Native: ${language.native ?? 'N/A'}'),
                                        Text(
                                            'RTL: ${language.rtl?.toString() ?? 'N/A'}'),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                      ),
              ],
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {});
        },
        tooltip: 'Refresh',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
