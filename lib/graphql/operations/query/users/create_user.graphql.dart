// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$PostUser {
  factory Variables$Mutation$PostUser({
    required String name,
    required String email,
  }) =>
      Variables$Mutation$PostUser._({
        r'name': name,
        r'email': email,
      });

  Variables$Mutation$PostUser._(this._$data);

  factory Variables$Mutation$PostUser.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    return Variables$Mutation$PostUser._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get email => (_$data['email'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$email = email;
    result$data['email'] = l$email;
    return result$data;
  }

  CopyWith$Variables$Mutation$PostUser<Variables$Mutation$PostUser>
      get copyWith => CopyWith$Variables$Mutation$PostUser(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostUser ||
        runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$email = email;
    return Object.hashAll([
      l$name,
      l$email,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$PostUser<TRes> {
  factory CopyWith$Variables$Mutation$PostUser(
    Variables$Mutation$PostUser instance,
    TRes Function(Variables$Mutation$PostUser) then,
  ) = _CopyWithImpl$Variables$Mutation$PostUser;

  factory CopyWith$Variables$Mutation$PostUser.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostUser;

  TRes call({
    String? name,
    String? email,
  });
}

class _CopyWithImpl$Variables$Mutation$PostUser<TRes>
    implements CopyWith$Variables$Mutation$PostUser<TRes> {
  _CopyWithImpl$Variables$Mutation$PostUser(
    this._instance,
    this._then,
  );

  final Variables$Mutation$PostUser _instance;

  final TRes Function(Variables$Mutation$PostUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? email = _undefined,
  }) =>
      _then(Variables$Mutation$PostUser._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
        if (email != _undefined && email != null) 'email': (email as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$PostUser<TRes>
    implements CopyWith$Variables$Mutation$PostUser<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostUser(this._res);

  TRes _res;

  call({
    String? name,
    String? email,
  }) =>
      _res;
}

class Mutation$PostUser {
  Mutation$PostUser({
    required this.createUser,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PostUser.fromJson(Map<String, dynamic> json) {
    final l$createUser = json['createUser'];
    final l$$__typename = json['__typename'];
    return Mutation$PostUser(
      createUser: Mutation$PostUser$createUser.fromJson(
          (l$createUser as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$PostUser$createUser createUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createUser = createUser;
    _resultData['createUser'] = l$createUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createUser = createUser;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createUser,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostUser || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createUser = createUser;
    final lOther$createUser = other.createUser;
    if (l$createUser != lOther$createUser) {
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

extension UtilityExtension$Mutation$PostUser on Mutation$PostUser {
  CopyWith$Mutation$PostUser<Mutation$PostUser> get copyWith =>
      CopyWith$Mutation$PostUser(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$PostUser<TRes> {
  factory CopyWith$Mutation$PostUser(
    Mutation$PostUser instance,
    TRes Function(Mutation$PostUser) then,
  ) = _CopyWithImpl$Mutation$PostUser;

  factory CopyWith$Mutation$PostUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostUser;

  TRes call({
    Mutation$PostUser$createUser? createUser,
    String? $__typename,
  });
  CopyWith$Mutation$PostUser$createUser<TRes> get createUser;
}

class _CopyWithImpl$Mutation$PostUser<TRes>
    implements CopyWith$Mutation$PostUser<TRes> {
  _CopyWithImpl$Mutation$PostUser(
    this._instance,
    this._then,
  );

  final Mutation$PostUser _instance;

  final TRes Function(Mutation$PostUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createUser = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PostUser(
        createUser: createUser == _undefined || createUser == null
            ? _instance.createUser
            : (createUser as Mutation$PostUser$createUser),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$PostUser$createUser<TRes> get createUser {
    final local$createUser = _instance.createUser;
    return CopyWith$Mutation$PostUser$createUser(
        local$createUser, (e) => call(createUser: e));
  }
}

class _CopyWithStubImpl$Mutation$PostUser<TRes>
    implements CopyWith$Mutation$PostUser<TRes> {
  _CopyWithStubImpl$Mutation$PostUser(this._res);

  TRes _res;

  call({
    Mutation$PostUser$createUser? createUser,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$PostUser$createUser<TRes> get createUser =>
      CopyWith$Mutation$PostUser$createUser.stub(_res);
}

const documentNodeMutationPostUser = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'PostUser'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'name')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'email')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'createUser'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'name'),
            value: VariableNode(name: NameNode(value: 'name')),
          ),
          ArgumentNode(
            name: NameNode(value: 'email'),
            value: VariableNode(name: NameNode(value: 'email')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'email'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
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
Mutation$PostUser _parserFn$Mutation$PostUser(Map<String, dynamic> data) =>
    Mutation$PostUser.fromJson(data);
typedef OnMutationCompleted$Mutation$PostUser = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$PostUser?,
);

class Options$Mutation$PostUser
    extends graphql.MutationOptions<Mutation$PostUser> {
  Options$Mutation$PostUser({
    String? operationName,
    required Variables$Mutation$PostUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PostUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$PostUser>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn$Mutation$PostUser(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPostUser,
          parserFn: _parserFn$Mutation$PostUser,
        );

  final OnMutationCompleted$Mutation$PostUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$PostUser
    extends graphql.WatchQueryOptions<Mutation$PostUser> {
  WatchOptions$Mutation$PostUser({
    String? operationName,
    required Variables$Mutation$PostUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostUser? typedOptimisticResult,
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
          document: documentNodeMutationPostUser,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$PostUser,
        );
}

extension ClientExtension$Mutation$PostUser on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$PostUser>> mutate$PostUser(
          Options$Mutation$PostUser options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation$PostUser> watchMutation$PostUser(
          WatchOptions$Mutation$PostUser options) =>
      this.watchMutation(options);
}

class Mutation$PostUser$HookResult {
  Mutation$PostUser$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$PostUser runMutation;

  final graphql.QueryResult<Mutation$PostUser> result;
}

Mutation$PostUser$HookResult useMutation$PostUser(
    [WidgetOptions$Mutation$PostUser? options]) {
  final result =
      graphql_flutter.useMutation(options ?? WidgetOptions$Mutation$PostUser());
  return Mutation$PostUser$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$PostUser> useWatchMutation$PostUser(
        WatchOptions$Mutation$PostUser options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$PostUser
    extends graphql.MutationOptions<Mutation$PostUser> {
  WidgetOptions$Mutation$PostUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PostUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$PostUser>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn$Mutation$PostUser(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPostUser,
          parserFn: _parserFn$Mutation$PostUser,
        );

  final OnMutationCompleted$Mutation$PostUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$PostUser
    = graphql.MultiSourceResult<Mutation$PostUser> Function(
  Variables$Mutation$PostUser, {
  Object? optimisticResult,
  Mutation$PostUser? typedOptimisticResult,
});
typedef Builder$Mutation$PostUser = widgets.Widget Function(
  RunMutation$Mutation$PostUser,
  graphql.QueryResult<Mutation$PostUser>?,
);

class Mutation$PostUser$Widget
    extends graphql_flutter.Mutation<Mutation$PostUser> {
  Mutation$PostUser$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$PostUser? options,
    required Builder$Mutation$PostUser builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$PostUser(),
          builder: (
            run,
            result,
          ) =>
              builder(
            (
              variables, {
              optimisticResult,
              typedOptimisticResult,
            }) =>
                run(
              variables.toJson(),
              optimisticResult:
                  optimisticResult ?? typedOptimisticResult?.toJson(),
            ),
            result,
          ),
        );
}

class Mutation$PostUser$createUser {
  Mutation$PostUser$createUser({
    required this.email,
    required this.id,
    required this.name,
    this.$__typename = 'User',
  });

  factory Mutation$PostUser$createUser.fromJson(Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Mutation$PostUser$createUser(
      email: (l$email as String),
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String email;

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostUser$createUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$PostUser$createUser
    on Mutation$PostUser$createUser {
  CopyWith$Mutation$PostUser$createUser<Mutation$PostUser$createUser>
      get copyWith => CopyWith$Mutation$PostUser$createUser(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$PostUser$createUser<TRes> {
  factory CopyWith$Mutation$PostUser$createUser(
    Mutation$PostUser$createUser instance,
    TRes Function(Mutation$PostUser$createUser) then,
  ) = _CopyWithImpl$Mutation$PostUser$createUser;

  factory CopyWith$Mutation$PostUser$createUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostUser$createUser;

  TRes call({
    String? email,
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$PostUser$createUser<TRes>
    implements CopyWith$Mutation$PostUser$createUser<TRes> {
  _CopyWithImpl$Mutation$PostUser$createUser(
    this._instance,
    this._then,
  );

  final Mutation$PostUser$createUser _instance;

  final TRes Function(Mutation$PostUser$createUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PostUser$createUser(
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$PostUser$createUser<TRes>
    implements CopyWith$Mutation$PostUser$createUser<TRes> {
  _CopyWithStubImpl$Mutation$PostUser$createUser(this._res);

  TRes _res;

  call({
    String? email,
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}
