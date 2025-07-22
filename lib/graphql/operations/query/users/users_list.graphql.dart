// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetUsersQuery {
  Query$GetUsersQuery({
    required this.users,
    this.$__typename = 'Query',
  });

  factory Query$GetUsersQuery.fromJson(Map<String, dynamic> json) {
    final l$users = json['users'];
    final l$$__typename = json['__typename'];
    return Query$GetUsersQuery(
      users: (l$users as List<dynamic>)
          .map((e) =>
              Query$GetUsersQuery$users.fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetUsersQuery$users> users;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$users = users;
    _resultData['users'] = l$users.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$users = users;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$users.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUsersQuery || runtimeType != other.runtimeType) {
      return false;
    }
    final l$users = users;
    final lOther$users = other.users;
    if (l$users.length != lOther$users.length) {
      return false;
    }
    for (int i = 0; i < l$users.length; i++) {
      final l$users$entry = l$users[i];
      final lOther$users$entry = lOther$users[i];
      if (l$users$entry != lOther$users$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetUsersQuery on Query$GetUsersQuery {
  CopyWith$Query$GetUsersQuery<Query$GetUsersQuery> get copyWith =>
      CopyWith$Query$GetUsersQuery(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUsersQuery<TRes> {
  factory CopyWith$Query$GetUsersQuery(
    Query$GetUsersQuery instance,
    TRes Function(Query$GetUsersQuery) then,
  ) = _CopyWithImpl$Query$GetUsersQuery;

  factory CopyWith$Query$GetUsersQuery.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUsersQuery;

  TRes call({
    List<Query$GetUsersQuery$users>? users,
    String? $__typename,
  });
  TRes users(
      Iterable<Query$GetUsersQuery$users> Function(
              Iterable<
                  CopyWith$Query$GetUsersQuery$users<
                      Query$GetUsersQuery$users>>)
          _fn);
}

class _CopyWithImpl$Query$GetUsersQuery<TRes>
    implements CopyWith$Query$GetUsersQuery<TRes> {
  _CopyWithImpl$Query$GetUsersQuery(
    this._instance,
    this._then,
  );

  final Query$GetUsersQuery _instance;

  final TRes Function(Query$GetUsersQuery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? users = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetUsersQuery(
        users: users == _undefined || users == null
            ? _instance.users
            : (users as List<Query$GetUsersQuery$users>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes users(
          Iterable<Query$GetUsersQuery$users> Function(
                  Iterable<
                      CopyWith$Query$GetUsersQuery$users<
                          Query$GetUsersQuery$users>>)
              _fn) =>
      call(
          users:
              _fn(_instance.users.map((e) => CopyWith$Query$GetUsersQuery$users(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$GetUsersQuery<TRes>
    implements CopyWith$Query$GetUsersQuery<TRes> {
  _CopyWithStubImpl$Query$GetUsersQuery(this._res);

  TRes _res;

  call({
    List<Query$GetUsersQuery$users>? users,
    String? $__typename,
  }) =>
      _res;

  users(_fn) => _res;
}

const documentNodeQueryGetUsersQuery = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetUsersQuery'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'users'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'id'),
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
            name: NameNode(value: 'email'),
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
Query$GetUsersQuery _parserFn$Query$GetUsersQuery(Map<String, dynamic> data) =>
    Query$GetUsersQuery.fromJson(data);
typedef OnQueryComplete$Query$GetUsersQuery = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetUsersQuery?,
);

class Options$Query$GetUsersQuery
    extends graphql.QueryOptions<Query$GetUsersQuery> {
  Options$Query$GetUsersQuery({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUsersQuery? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetUsersQuery? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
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
                    data == null ? null : _parserFn$Query$GetUsersQuery(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetUsersQuery,
          parserFn: _parserFn$Query$GetUsersQuery,
        );

  final OnQueryComplete$Query$GetUsersQuery? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetUsersQuery
    extends graphql.WatchQueryOptions<Query$GetUsersQuery> {
  WatchOptions$Query$GetUsersQuery({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUsersQuery? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryGetUsersQuery,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetUsersQuery,
        );
}

class FetchMoreOptions$Query$GetUsersQuery extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetUsersQuery(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryGetUsersQuery,
        );
}

extension ClientExtension$Query$GetUsersQuery on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetUsersQuery>> query$GetUsersQuery(
          [Options$Query$GetUsersQuery? options]) async =>
      await this.query(options ?? Options$Query$GetUsersQuery());
  graphql.ObservableQuery<Query$GetUsersQuery> watchQuery$GetUsersQuery(
          [WatchOptions$Query$GetUsersQuery? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetUsersQuery());
  void writeQuery$GetUsersQuery({
    required Query$GetUsersQuery data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryGetUsersQuery)),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query$GetUsersQuery? readQuery$GetUsersQuery({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetUsersQuery)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetUsersQuery.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetUsersQuery> useQuery$GetUsersQuery(
        [Options$Query$GetUsersQuery? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetUsersQuery());
graphql.ObservableQuery<Query$GetUsersQuery> useWatchQuery$GetUsersQuery(
        [WatchOptions$Query$GetUsersQuery? options]) =>
    graphql_flutter
        .useWatchQuery(options ?? WatchOptions$Query$GetUsersQuery());

class Query$GetUsersQuery$Widget
    extends graphql_flutter.Query<Query$GetUsersQuery> {
  Query$GetUsersQuery$Widget({
    widgets.Key? key,
    Options$Query$GetUsersQuery? options,
    required graphql_flutter.QueryBuilder<Query$GetUsersQuery> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$GetUsersQuery(),
          builder: builder,
        );
}

class Query$GetUsersQuery$users {
  Query$GetUsersQuery$users({
    required this.id,
    required this.name,
    required this.email,
    this.$__typename = 'User',
  });

  factory Query$GetUsersQuery$users.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Query$GetUsersQuery$users(
      id: (l$id as String),
      name: (l$name as String),
      email: (l$email as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$email,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUsersQuery$users ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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

extension UtilityExtension$Query$GetUsersQuery$users
    on Query$GetUsersQuery$users {
  CopyWith$Query$GetUsersQuery$users<Query$GetUsersQuery$users> get copyWith =>
      CopyWith$Query$GetUsersQuery$users(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUsersQuery$users<TRes> {
  factory CopyWith$Query$GetUsersQuery$users(
    Query$GetUsersQuery$users instance,
    TRes Function(Query$GetUsersQuery$users) then,
  ) = _CopyWithImpl$Query$GetUsersQuery$users;

  factory CopyWith$Query$GetUsersQuery$users.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUsersQuery$users;

  TRes call({
    String? id,
    String? name,
    String? email,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetUsersQuery$users<TRes>
    implements CopyWith$Query$GetUsersQuery$users<TRes> {
  _CopyWithImpl$Query$GetUsersQuery$users(
    this._instance,
    this._then,
  );

  final Query$GetUsersQuery$users _instance;

  final TRes Function(Query$GetUsersQuery$users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetUsersQuery$users(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetUsersQuery$users<TRes>
    implements CopyWith$Query$GetUsersQuery$users<TRes> {
  _CopyWithStubImpl$Query$GetUsersQuery$users(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? email,
    String? $__typename,
  }) =>
      _res;
}
