// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetCountryLanguages {
  factory Variables$Query$GetCountryLanguages({required String code}) =>
      Variables$Query$GetCountryLanguages._({
        r'code': code,
      });

  Variables$Query$GetCountryLanguages._(this._$data);

  factory Variables$Query$GetCountryLanguages.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$code = data['code'];
    result$data['code'] = (l$code as String);
    return Variables$Query$GetCountryLanguages._(result$data);
  }

  Map<String, dynamic> _$data;

  String get code => (_$data['code'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$code = code;
    result$data['code'] = l$code;
    return result$data;
  }

  CopyWith$Variables$Query$GetCountryLanguages<
          Variables$Query$GetCountryLanguages>
      get copyWith => CopyWith$Variables$Query$GetCountryLanguages(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetCountryLanguages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$code = code;
    return Object.hashAll([l$code]);
  }
}

abstract class CopyWith$Variables$Query$GetCountryLanguages<TRes> {
  factory CopyWith$Variables$Query$GetCountryLanguages(
    Variables$Query$GetCountryLanguages instance,
    TRes Function(Variables$Query$GetCountryLanguages) then,
  ) = _CopyWithImpl$Variables$Query$GetCountryLanguages;

  factory CopyWith$Variables$Query$GetCountryLanguages.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetCountryLanguages;

  TRes call({String? code});
}

class _CopyWithImpl$Variables$Query$GetCountryLanguages<TRes>
    implements CopyWith$Variables$Query$GetCountryLanguages<TRes> {
  _CopyWithImpl$Variables$Query$GetCountryLanguages(
    this._instance,
    this._then,
  );

  final Variables$Query$GetCountryLanguages _instance;

  final TRes Function(Variables$Query$GetCountryLanguages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? code = _undefined}) =>
      _then(Variables$Query$GetCountryLanguages._({
        ..._instance._$data,
        if (code != _undefined && code != null) 'code': (code as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$GetCountryLanguages<TRes>
    implements CopyWith$Variables$Query$GetCountryLanguages<TRes> {
  _CopyWithStubImpl$Variables$Query$GetCountryLanguages(this._res);

  TRes _res;

  call({String? code}) => _res;
}

class Query$GetCountryLanguages {
  Query$GetCountryLanguages({
    this.country,
    this.$__typename = 'Query',
  });

  factory Query$GetCountryLanguages.fromJson(Map<String, dynamic> json) {
    final l$country = json['country'];
    final l$$__typename = json['__typename'];
    return Query$GetCountryLanguages(
      country: l$country == null
          ? null
          : Query$GetCountryLanguages$country.fromJson(
              (l$country as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetCountryLanguages$country? country;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$country = country;
    _resultData['country'] = l$country?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$country = country;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$country,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCountryLanguages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetCountryLanguages
    on Query$GetCountryLanguages {
  CopyWith$Query$GetCountryLanguages<Query$GetCountryLanguages> get copyWith =>
      CopyWith$Query$GetCountryLanguages(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetCountryLanguages<TRes> {
  factory CopyWith$Query$GetCountryLanguages(
    Query$GetCountryLanguages instance,
    TRes Function(Query$GetCountryLanguages) then,
  ) = _CopyWithImpl$Query$GetCountryLanguages;

  factory CopyWith$Query$GetCountryLanguages.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountryLanguages;

  TRes call({
    Query$GetCountryLanguages$country? country,
    String? $__typename,
  });
  CopyWith$Query$GetCountryLanguages$country<TRes> get country;
}

class _CopyWithImpl$Query$GetCountryLanguages<TRes>
    implements CopyWith$Query$GetCountryLanguages<TRes> {
  _CopyWithImpl$Query$GetCountryLanguages(
    this._instance,
    this._then,
  );

  final Query$GetCountryLanguages _instance;

  final TRes Function(Query$GetCountryLanguages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? country = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountryLanguages(
        country: country == _undefined
            ? _instance.country
            : (country as Query$GetCountryLanguages$country?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetCountryLanguages$country<TRes> get country {
    final local$country = _instance.country;
    return local$country == null
        ? CopyWith$Query$GetCountryLanguages$country.stub(_then(_instance))
        : CopyWith$Query$GetCountryLanguages$country(
            local$country, (e) => call(country: e));
  }
}

class _CopyWithStubImpl$Query$GetCountryLanguages<TRes>
    implements CopyWith$Query$GetCountryLanguages<TRes> {
  _CopyWithStubImpl$Query$GetCountryLanguages(this._res);

  TRes _res;

  call({
    Query$GetCountryLanguages$country? country,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetCountryLanguages$country<TRes> get country =>
      CopyWith$Query$GetCountryLanguages$country.stub(_res);
}

const documentNodeQueryGetCountryLanguages = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetCountryLanguages'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'code')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'country'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'code'),
            value: VariableNode(name: NameNode(value: 'code')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'languages'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'code'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'rtl'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'native'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'emojiU'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ]),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Query$GetCountryLanguages _parserFn$Query$GetCountryLanguages(
        Map<String, dynamic> data) =>
    Query$GetCountryLanguages.fromJson(data);
typedef OnQueryComplete$Query$GetCountryLanguages = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetCountryLanguages?,
);

class Options$Query$GetCountryLanguages
    extends graphql.QueryOptions<Query$GetCountryLanguages> {
  Options$Query$GetCountryLanguages({
    String? operationName,
    required Variables$Query$GetCountryLanguages variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountryLanguages? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetCountryLanguages? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null
                        ? null
                        : _parserFn$Query$GetCountryLanguages(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetCountryLanguages,
          parserFn: _parserFn$Query$GetCountryLanguages,
        );

  final OnQueryComplete$Query$GetCountryLanguages? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetCountryLanguages
    extends graphql.WatchQueryOptions<Query$GetCountryLanguages> {
  WatchOptions$Query$GetCountryLanguages({
    String? operationName,
    required Variables$Query$GetCountryLanguages variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountryLanguages? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryGetCountryLanguages,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetCountryLanguages,
        );
}

class FetchMoreOptions$Query$GetCountryLanguages
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetCountryLanguages({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetCountryLanguages variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryGetCountryLanguages,
        );
}

extension ClientExtension$Query$GetCountryLanguages on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetCountryLanguages>>
      query$GetCountryLanguages(
              Options$Query$GetCountryLanguages options) async =>
          await this.query(options);
  graphql.ObservableQuery<Query$GetCountryLanguages>
      watchQuery$GetCountryLanguages(
              WatchOptions$Query$GetCountryLanguages options) =>
          this.watchQuery(options);
  void writeQuery$GetCountryLanguages({
    required Query$GetCountryLanguages data,
    required Variables$Query$GetCountryLanguages variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetCountryLanguages),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query$GetCountryLanguages? readQuery$GetCountryLanguages({
    required Variables$Query$GetCountryLanguages variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation:
            graphql.Operation(document: documentNodeQueryGetCountryLanguages),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetCountryLanguages.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetCountryLanguages>
    useQuery$GetCountryLanguages(Options$Query$GetCountryLanguages options) =>
        graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetCountryLanguages>
    useWatchQuery$GetCountryLanguages(
            WatchOptions$Query$GetCountryLanguages options) =>
        graphql_flutter.useWatchQuery(options);

class Query$GetCountryLanguages$Widget
    extends graphql_flutter.Query<Query$GetCountryLanguages> {
  Query$GetCountryLanguages$Widget({
    widgets.Key? key,
    required Options$Query$GetCountryLanguages options,
    required graphql_flutter.QueryBuilder<Query$GetCountryLanguages> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$GetCountryLanguages$country {
  Query$GetCountryLanguages$country({
    this.languages,
    this.emojiU,
    this.$__typename = 'Country',
  });

  factory Query$GetCountryLanguages$country.fromJson(
      Map<String, dynamic> json) {
    final l$languages = json['languages'];
    final l$emojiU = json['emojiU'];
    final l$$__typename = json['__typename'];
    return Query$GetCountryLanguages$country(
      languages: (l$languages as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : Query$GetCountryLanguages$country$languages.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      emojiU: (l$emojiU as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetCountryLanguages$country$languages?>? languages;

  final String? emojiU;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$languages = languages;
    _resultData['languages'] = l$languages?.map((e) => e?.toJson()).toList();
    final l$emojiU = emojiU;
    _resultData['emojiU'] = l$emojiU;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$languages = languages;
    final l$emojiU = emojiU;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$languages == null ? null : Object.hashAll(l$languages.map((v) => v)),
      l$emojiU,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCountryLanguages$country ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$languages = languages;
    final lOther$languages = other.languages;
    if (l$languages != null && lOther$languages != null) {
      if (l$languages.length != lOther$languages.length) {
        return false;
      }
      for (int i = 0; i < l$languages.length; i++) {
        final l$languages$entry = l$languages[i];
        final lOther$languages$entry = lOther$languages[i];
        if (l$languages$entry != lOther$languages$entry) {
          return false;
        }
      }
    } else if (l$languages != lOther$languages) {
      return false;
    }
    final l$emojiU = emojiU;
    final lOther$emojiU = other.emojiU;
    if (l$emojiU != lOther$emojiU) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetCountryLanguages$country
    on Query$GetCountryLanguages$country {
  CopyWith$Query$GetCountryLanguages$country<Query$GetCountryLanguages$country>
      get copyWith => CopyWith$Query$GetCountryLanguages$country(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetCountryLanguages$country<TRes> {
  factory CopyWith$Query$GetCountryLanguages$country(
    Query$GetCountryLanguages$country instance,
    TRes Function(Query$GetCountryLanguages$country) then,
  ) = _CopyWithImpl$Query$GetCountryLanguages$country;

  factory CopyWith$Query$GetCountryLanguages$country.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountryLanguages$country;

  TRes call({
    List<Query$GetCountryLanguages$country$languages?>? languages,
    String? emojiU,
    String? $__typename,
  });
  TRes languages(
      Iterable<Query$GetCountryLanguages$country$languages?>? Function(
              Iterable<
                  CopyWith$Query$GetCountryLanguages$country$languages<
                      Query$GetCountryLanguages$country$languages>?>?)
          _fn);
}

class _CopyWithImpl$Query$GetCountryLanguages$country<TRes>
    implements CopyWith$Query$GetCountryLanguages$country<TRes> {
  _CopyWithImpl$Query$GetCountryLanguages$country(
    this._instance,
    this._then,
  );

  final Query$GetCountryLanguages$country _instance;

  final TRes Function(Query$GetCountryLanguages$country) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? languages = _undefined,
    Object? emojiU = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountryLanguages$country(
        languages: languages == _undefined
            ? _instance.languages
            : (languages
                as List<Query$GetCountryLanguages$country$languages?>?),
        emojiU: emojiU == _undefined ? _instance.emojiU : (emojiU as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes languages(
          Iterable<Query$GetCountryLanguages$country$languages?>? Function(
                  Iterable<
                      CopyWith$Query$GetCountryLanguages$country$languages<
                          Query$GetCountryLanguages$country$languages>?>?)
              _fn) =>
      call(
          languages: _fn(_instance.languages?.map((e) => e == null
              ? null
              : CopyWith$Query$GetCountryLanguages$country$languages(
                  e,
                  (i) => i,
                )))?.toList());
}

class _CopyWithStubImpl$Query$GetCountryLanguages$country<TRes>
    implements CopyWith$Query$GetCountryLanguages$country<TRes> {
  _CopyWithStubImpl$Query$GetCountryLanguages$country(this._res);

  TRes _res;

  call({
    List<Query$GetCountryLanguages$country$languages?>? languages,
    String? emojiU,
    String? $__typename,
  }) =>
      _res;

  languages(_fn) => _res;
}

class Query$GetCountryLanguages$country$languages {
  Query$GetCountryLanguages$country$languages({
    required this.code,
    this.rtl,
    this.native,
    this.$__typename = 'Language',
  });

  factory Query$GetCountryLanguages$country$languages.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$rtl = json['rtl'];
    final l$native = json['native'];
    final l$$__typename = json['__typename'];
    return Query$GetCountryLanguages$country$languages(
      code: (l$code as String),
      rtl: (l$rtl as bool?),
      native: (l$native as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final bool? rtl;

  final String? native;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$rtl = rtl;
    _resultData['rtl'] = l$rtl;
    final l$native = native;
    _resultData['native'] = l$native;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$rtl = rtl;
    final l$native = native;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$rtl,
      l$native,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCountryLanguages$country$languages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$rtl = rtl;
    final lOther$rtl = other.rtl;
    if (l$rtl != lOther$rtl) {
      return false;
    }
    final l$native = native;
    final lOther$native = other.native;
    if (l$native != lOther$native) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetCountryLanguages$country$languages
    on Query$GetCountryLanguages$country$languages {
  CopyWith$Query$GetCountryLanguages$country$languages<
          Query$GetCountryLanguages$country$languages>
      get copyWith => CopyWith$Query$GetCountryLanguages$country$languages(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetCountryLanguages$country$languages<TRes> {
  factory CopyWith$Query$GetCountryLanguages$country$languages(
    Query$GetCountryLanguages$country$languages instance,
    TRes Function(Query$GetCountryLanguages$country$languages) then,
  ) = _CopyWithImpl$Query$GetCountryLanguages$country$languages;

  factory CopyWith$Query$GetCountryLanguages$country$languages.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountryLanguages$country$languages;

  TRes call({
    String? code,
    bool? rtl,
    String? native,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetCountryLanguages$country$languages<TRes>
    implements CopyWith$Query$GetCountryLanguages$country$languages<TRes> {
  _CopyWithImpl$Query$GetCountryLanguages$country$languages(
    this._instance,
    this._then,
  );

  final Query$GetCountryLanguages$country$languages _instance;

  final TRes Function(Query$GetCountryLanguages$country$languages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? rtl = _undefined,
    Object? native = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountryLanguages$country$languages(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        rtl: rtl == _undefined ? _instance.rtl : (rtl as bool?),
        native: native == _undefined ? _instance.native : (native as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetCountryLanguages$country$languages<TRes>
    implements CopyWith$Query$GetCountryLanguages$country$languages<TRes> {
  _CopyWithStubImpl$Query$GetCountryLanguages$country$languages(this._res);

  TRes _res;

  call({
    String? code,
    bool? rtl,
    String? native,
    String? $__typename,
  }) =>
      _res;
}
