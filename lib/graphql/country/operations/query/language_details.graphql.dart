// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetLanguageDetails {
  factory Variables$Query$GetLanguageDetails({required String code}) =>
      Variables$Query$GetLanguageDetails._({
        r'code': code,
      });

  Variables$Query$GetLanguageDetails._(this._$data);

  factory Variables$Query$GetLanguageDetails.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$code = data['code'];
    result$data['code'] = (l$code as String);
    return Variables$Query$GetLanguageDetails._(result$data);
  }

  Map<String, dynamic> _$data;

  String get code => (_$data['code'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$code = code;
    result$data['code'] = l$code;
    return result$data;
  }

  CopyWith$Variables$Query$GetLanguageDetails<
          Variables$Query$GetLanguageDetails>
      get copyWith => CopyWith$Variables$Query$GetLanguageDetails(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetLanguageDetails ||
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

abstract class CopyWith$Variables$Query$GetLanguageDetails<TRes> {
  factory CopyWith$Variables$Query$GetLanguageDetails(
    Variables$Query$GetLanguageDetails instance,
    TRes Function(Variables$Query$GetLanguageDetails) then,
  ) = _CopyWithImpl$Variables$Query$GetLanguageDetails;

  factory CopyWith$Variables$Query$GetLanguageDetails.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetLanguageDetails;

  TRes call({String? code});
}

class _CopyWithImpl$Variables$Query$GetLanguageDetails<TRes>
    implements CopyWith$Variables$Query$GetLanguageDetails<TRes> {
  _CopyWithImpl$Variables$Query$GetLanguageDetails(
    this._instance,
    this._then,
  );

  final Variables$Query$GetLanguageDetails _instance;

  final TRes Function(Variables$Query$GetLanguageDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? code = _undefined}) =>
      _then(Variables$Query$GetLanguageDetails._({
        ..._instance._$data,
        if (code != _undefined && code != null) 'code': (code as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$GetLanguageDetails<TRes>
    implements CopyWith$Variables$Query$GetLanguageDetails<TRes> {
  _CopyWithStubImpl$Variables$Query$GetLanguageDetails(this._res);

  TRes _res;

  call({String? code}) => _res;
}

class Query$GetLanguageDetails {
  Query$GetLanguageDetails({
    this.language,
    this.$__typename = 'Query',
  });

  factory Query$GetLanguageDetails.fromJson(Map<String, dynamic> json) {
    final l$language = json['language'];
    final l$$__typename = json['__typename'];
    return Query$GetLanguageDetails(
      language: l$language == null
          ? null
          : Query$GetLanguageDetails$language.fromJson(
              (l$language as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetLanguageDetails$language? language;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$language = language;
    _resultData['language'] = l$language?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$language = language;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$language,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetLanguageDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$language = language;
    final lOther$language = other.language;
    if (l$language != lOther$language) {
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

extension UtilityExtension$Query$GetLanguageDetails
    on Query$GetLanguageDetails {
  CopyWith$Query$GetLanguageDetails<Query$GetLanguageDetails> get copyWith =>
      CopyWith$Query$GetLanguageDetails(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetLanguageDetails<TRes> {
  factory CopyWith$Query$GetLanguageDetails(
    Query$GetLanguageDetails instance,
    TRes Function(Query$GetLanguageDetails) then,
  ) = _CopyWithImpl$Query$GetLanguageDetails;

  factory CopyWith$Query$GetLanguageDetails.stub(TRes res) =
      _CopyWithStubImpl$Query$GetLanguageDetails;

  TRes call({
    Query$GetLanguageDetails$language? language,
    String? $__typename,
  });
  CopyWith$Query$GetLanguageDetails$language<TRes> get language;
}

class _CopyWithImpl$Query$GetLanguageDetails<TRes>
    implements CopyWith$Query$GetLanguageDetails<TRes> {
  _CopyWithImpl$Query$GetLanguageDetails(
    this._instance,
    this._then,
  );

  final Query$GetLanguageDetails _instance;

  final TRes Function(Query$GetLanguageDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? language = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetLanguageDetails(
        language: language == _undefined
            ? _instance.language
            : (language as Query$GetLanguageDetails$language?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetLanguageDetails$language<TRes> get language {
    final local$language = _instance.language;
    return local$language == null
        ? CopyWith$Query$GetLanguageDetails$language.stub(_then(_instance))
        : CopyWith$Query$GetLanguageDetails$language(
            local$language, (e) => call(language: e));
  }
}

class _CopyWithStubImpl$Query$GetLanguageDetails<TRes>
    implements CopyWith$Query$GetLanguageDetails<TRes> {
  _CopyWithStubImpl$Query$GetLanguageDetails(this._res);

  TRes _res;

  call({
    Query$GetLanguageDetails$language? language,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetLanguageDetails$language<TRes> get language =>
      CopyWith$Query$GetLanguageDetails$language.stub(_res);
}

const documentNodeQueryGetLanguageDetails = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetLanguageDetails'),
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
        name: NameNode(value: 'language'),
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
            name: NameNode(value: 'code'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'name'),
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
            name: NameNode(value: 'rtl'),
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
Query$GetLanguageDetails _parserFn$Query$GetLanguageDetails(
        Map<String, dynamic> data) =>
    Query$GetLanguageDetails.fromJson(data);
typedef OnQueryComplete$Query$GetLanguageDetails = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetLanguageDetails?,
);

class Options$Query$GetLanguageDetails
    extends graphql.QueryOptions<Query$GetLanguageDetails> {
  Options$Query$GetLanguageDetails({
    String? operationName,
    required Variables$Query$GetLanguageDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetLanguageDetails? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetLanguageDetails? onComplete,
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
                        : _parserFn$Query$GetLanguageDetails(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetLanguageDetails,
          parserFn: _parserFn$Query$GetLanguageDetails,
        );

  final OnQueryComplete$Query$GetLanguageDetails? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetLanguageDetails
    extends graphql.WatchQueryOptions<Query$GetLanguageDetails> {
  WatchOptions$Query$GetLanguageDetails({
    String? operationName,
    required Variables$Query$GetLanguageDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetLanguageDetails? typedOptimisticResult,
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
          document: documentNodeQueryGetLanguageDetails,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetLanguageDetails,
        );
}

class FetchMoreOptions$Query$GetLanguageDetails
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetLanguageDetails({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetLanguageDetails variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryGetLanguageDetails,
        );
}

extension ClientExtension$Query$GetLanguageDetails on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetLanguageDetails>>
      query$GetLanguageDetails(
              Options$Query$GetLanguageDetails options) async =>
          await this.query(options);
  graphql.ObservableQuery<Query$GetLanguageDetails>
      watchQuery$GetLanguageDetails(
              WatchOptions$Query$GetLanguageDetails options) =>
          this.watchQuery(options);
  void writeQuery$GetLanguageDetails({
    required Query$GetLanguageDetails data,
    required Variables$Query$GetLanguageDetails variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetLanguageDetails),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query$GetLanguageDetails? readQuery$GetLanguageDetails({
    required Variables$Query$GetLanguageDetails variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation:
            graphql.Operation(document: documentNodeQueryGetLanguageDetails),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetLanguageDetails.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetLanguageDetails>
    useQuery$GetLanguageDetails(Options$Query$GetLanguageDetails options) =>
        graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetLanguageDetails>
    useWatchQuery$GetLanguageDetails(
            WatchOptions$Query$GetLanguageDetails options) =>
        graphql_flutter.useWatchQuery(options);

class Query$GetLanguageDetails$Widget
    extends graphql_flutter.Query<Query$GetLanguageDetails> {
  Query$GetLanguageDetails$Widget({
    widgets.Key? key,
    required Options$Query$GetLanguageDetails options,
    required graphql_flutter.QueryBuilder<Query$GetLanguageDetails> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$GetLanguageDetails$language {
  Query$GetLanguageDetails$language({
    required this.code,
    this.name,
    this.native,
    this.rtl,
    this.$__typename = 'Language',
  });

  factory Query$GetLanguageDetails$language.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$native = json['native'];
    final l$rtl = json['rtl'];
    final l$$__typename = json['__typename'];
    return Query$GetLanguageDetails$language(
      code: (l$code as String),
      name: (l$name as String?),
      native: (l$native as String?),
      rtl: (l$rtl as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String? name;

  final String? native;

  final bool? rtl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$native = native;
    _resultData['native'] = l$native;
    final l$rtl = rtl;
    _resultData['rtl'] = l$rtl;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$native = native;
    final l$rtl = rtl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$native,
      l$rtl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetLanguageDetails$language ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$native = native;
    final lOther$native = other.native;
    if (l$native != lOther$native) {
      return false;
    }
    final l$rtl = rtl;
    final lOther$rtl = other.rtl;
    if (l$rtl != lOther$rtl) {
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

extension UtilityExtension$Query$GetLanguageDetails$language
    on Query$GetLanguageDetails$language {
  CopyWith$Query$GetLanguageDetails$language<Query$GetLanguageDetails$language>
      get copyWith => CopyWith$Query$GetLanguageDetails$language(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetLanguageDetails$language<TRes> {
  factory CopyWith$Query$GetLanguageDetails$language(
    Query$GetLanguageDetails$language instance,
    TRes Function(Query$GetLanguageDetails$language) then,
  ) = _CopyWithImpl$Query$GetLanguageDetails$language;

  factory CopyWith$Query$GetLanguageDetails$language.stub(TRes res) =
      _CopyWithStubImpl$Query$GetLanguageDetails$language;

  TRes call({
    String? code,
    String? name,
    String? native,
    bool? rtl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetLanguageDetails$language<TRes>
    implements CopyWith$Query$GetLanguageDetails$language<TRes> {
  _CopyWithImpl$Query$GetLanguageDetails$language(
    this._instance,
    this._then,
  );

  final Query$GetLanguageDetails$language _instance;

  final TRes Function(Query$GetLanguageDetails$language) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? native = _undefined,
    Object? rtl = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetLanguageDetails$language(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined ? _instance.name : (name as String?),
        native: native == _undefined ? _instance.native : (native as String?),
        rtl: rtl == _undefined ? _instance.rtl : (rtl as bool?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetLanguageDetails$language<TRes>
    implements CopyWith$Query$GetLanguageDetails$language<TRes> {
  _CopyWithStubImpl$Query$GetLanguageDetails$language(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? native,
    bool? rtl,
    String? $__typename,
  }) =>
      _res;
}
