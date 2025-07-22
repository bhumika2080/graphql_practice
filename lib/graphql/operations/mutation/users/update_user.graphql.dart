// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$PutUserData {
  factory Variables$Mutation$PutUserData({
    required String updateUserId,
    String? name,
    String? email,
  }) =>
      Variables$Mutation$PutUserData._({
        r'updateUserId': updateUserId,
        if (name != null) r'name': name,
        if (email != null) r'email': email,
      });

  Variables$Mutation$PutUserData._(this._$data);

  factory Variables$Mutation$PutUserData.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$updateUserId = data['updateUserId'];
    result$data['updateUserId'] = (l$updateUserId as String);
    if (data.containsKey('name')) {
      final l$name = data['name'];
      result$data['name'] = (l$name as String?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    return Variables$Mutation$PutUserData._(result$data);
  }

  Map<String, dynamic> _$data;

  String get updateUserId => (_$data['updateUserId'] as String);

  String? get name => (_$data['name'] as String?);

  String? get email => (_$data['email'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateUserId = updateUserId;
    result$data['updateUserId'] = l$updateUserId;
    if (_$data.containsKey('name')) {
      final l$name = name;
      result$data['name'] = l$name;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$PutUserData<Variables$Mutation$PutUserData>
      get copyWith => CopyWith$Variables$Mutation$PutUserData(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PutUserData ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateUserId = updateUserId;
    final lOther$updateUserId = other.updateUserId;
    if (l$updateUserId != lOther$updateUserId) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (_$data.containsKey('name') != other._$data.containsKey('name')) {
      return false;
    }
    if (l$name != lOther$name) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (_$data.containsKey('email') != other._$data.containsKey('email')) {
      return false;
    }
    if (l$email != lOther$email) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateUserId = updateUserId;
    final l$name = name;
    final l$email = email;
    return Object.hashAll([
      l$updateUserId,
      _$data.containsKey('name') ? l$name : const {},
      _$data.containsKey('email') ? l$email : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$PutUserData<TRes> {
  factory CopyWith$Variables$Mutation$PutUserData(
    Variables$Mutation$PutUserData instance,
    TRes Function(Variables$Mutation$PutUserData) then,
  ) = _CopyWithImpl$Variables$Mutation$PutUserData;

  factory CopyWith$Variables$Mutation$PutUserData.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PutUserData;

  TRes call({
    String? updateUserId,
    String? name,
    String? email,
  });
}

class _CopyWithImpl$Variables$Mutation$PutUserData<TRes>
    implements CopyWith$Variables$Mutation$PutUserData<TRes> {
  _CopyWithImpl$Variables$Mutation$PutUserData(
    this._instance,
    this._then,
  );

  final Variables$Mutation$PutUserData _instance;

  final TRes Function(Variables$Mutation$PutUserData) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateUserId = _undefined,
    Object? name = _undefined,
    Object? email = _undefined,
  }) =>
      _then(Variables$Mutation$PutUserData._({
        ..._instance._$data,
        if (updateUserId != _undefined && updateUserId != null)
          'updateUserId': (updateUserId as String),
        if (name != _undefined) 'name': (name as String?),
        if (email != _undefined) 'email': (email as String?),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$PutUserData<TRes>
    implements CopyWith$Variables$Mutation$PutUserData<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PutUserData(this._res);

  TRes _res;

  call({
    String? updateUserId,
    String? name,
    String? email,
  }) =>
      _res;
}

class Mutation$PutUserData {
  Mutation$PutUserData({
    required this.updateUser,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PutUserData.fromJson(Map<String, dynamic> json) {
    final l$updateUser = json['updateUser'];
    final l$$__typename = json['__typename'];
    return Mutation$PutUserData(
      updateUser: Mutation$PutUserData$updateUser.fromJson(
          (l$updateUser as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$PutUserData$updateUser updateUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateUser = updateUser;
    _resultData['updateUser'] = l$updateUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateUser = updateUser;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$updateUser,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PutUserData || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateUser = updateUser;
    final lOther$updateUser = other.updateUser;
    if (l$updateUser != lOther$updateUser) {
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

extension UtilityExtension$Mutation$PutUserData on Mutation$PutUserData {
  CopyWith$Mutation$PutUserData<Mutation$PutUserData> get copyWith =>
      CopyWith$Mutation$PutUserData(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$PutUserData<TRes> {
  factory CopyWith$Mutation$PutUserData(
    Mutation$PutUserData instance,
    TRes Function(Mutation$PutUserData) then,
  ) = _CopyWithImpl$Mutation$PutUserData;

  factory CopyWith$Mutation$PutUserData.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PutUserData;

  TRes call({
    Mutation$PutUserData$updateUser? updateUser,
    String? $__typename,
  });
  CopyWith$Mutation$PutUserData$updateUser<TRes> get updateUser;
}

class _CopyWithImpl$Mutation$PutUserData<TRes>
    implements CopyWith$Mutation$PutUserData<TRes> {
  _CopyWithImpl$Mutation$PutUserData(
    this._instance,
    this._then,
  );

  final Mutation$PutUserData _instance;

  final TRes Function(Mutation$PutUserData) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateUser = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PutUserData(
        updateUser: updateUser == _undefined || updateUser == null
            ? _instance.updateUser
            : (updateUser as Mutation$PutUserData$updateUser),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$PutUserData$updateUser<TRes> get updateUser {
    final local$updateUser = _instance.updateUser;
    return CopyWith$Mutation$PutUserData$updateUser(
        local$updateUser, (e) => call(updateUser: e));
  }
}

class _CopyWithStubImpl$Mutation$PutUserData<TRes>
    implements CopyWith$Mutation$PutUserData<TRes> {
  _CopyWithStubImpl$Mutation$PutUserData(this._res);

  TRes _res;

  call({
    Mutation$PutUserData$updateUser? updateUser,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$PutUserData$updateUser<TRes> get updateUser =>
      CopyWith$Mutation$PutUserData$updateUser.stub(_res);
}

const documentNodeMutationPutUserData = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'PutUserData'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'updateUserId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'name')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'email')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'updateUser'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'id'),
            value: VariableNode(name: NameNode(value: 'updateUserId')),
          ),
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
Mutation$PutUserData _parserFn$Mutation$PutUserData(
        Map<String, dynamic> data) =>
    Mutation$PutUserData.fromJson(data);
typedef OnMutationCompleted$Mutation$PutUserData = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$PutUserData?,
);

class Options$Mutation$PutUserData
    extends graphql.MutationOptions<Mutation$PutUserData> {
  Options$Mutation$PutUserData({
    String? operationName,
    required Variables$Mutation$PutUserData variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PutUserData? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PutUserData? onCompleted,
    graphql.OnMutationUpdate<Mutation$PutUserData>? update,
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
                    data == null ? null : _parserFn$Mutation$PutUserData(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPutUserData,
          parserFn: _parserFn$Mutation$PutUserData,
        );

  final OnMutationCompleted$Mutation$PutUserData? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$PutUserData
    extends graphql.WatchQueryOptions<Mutation$PutUserData> {
  WatchOptions$Mutation$PutUserData({
    String? operationName,
    required Variables$Mutation$PutUserData variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PutUserData? typedOptimisticResult,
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
          document: documentNodeMutationPutUserData,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$PutUserData,
        );
}

extension ClientExtension$Mutation$PutUserData on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$PutUserData>> mutate$PutUserData(
          Options$Mutation$PutUserData options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation$PutUserData> watchMutation$PutUserData(
          WatchOptions$Mutation$PutUserData options) =>
      this.watchMutation(options);
}

class Mutation$PutUserData$HookResult {
  Mutation$PutUserData$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$PutUserData runMutation;

  final graphql.QueryResult<Mutation$PutUserData> result;
}

Mutation$PutUserData$HookResult useMutation$PutUserData(
    [WidgetOptions$Mutation$PutUserData? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$PutUserData());
  return Mutation$PutUserData$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$PutUserData> useWatchMutation$PutUserData(
        WatchOptions$Mutation$PutUserData options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$PutUserData
    extends graphql.MutationOptions<Mutation$PutUserData> {
  WidgetOptions$Mutation$PutUserData({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PutUserData? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PutUserData? onCompleted,
    graphql.OnMutationUpdate<Mutation$PutUserData>? update,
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
                    data == null ? null : _parserFn$Mutation$PutUserData(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPutUserData,
          parserFn: _parserFn$Mutation$PutUserData,
        );

  final OnMutationCompleted$Mutation$PutUserData? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$PutUserData
    = graphql.MultiSourceResult<Mutation$PutUserData> Function(
  Variables$Mutation$PutUserData, {
  Object? optimisticResult,
  Mutation$PutUserData? typedOptimisticResult,
});
typedef Builder$Mutation$PutUserData = widgets.Widget Function(
  RunMutation$Mutation$PutUserData,
  graphql.QueryResult<Mutation$PutUserData>?,
);

class Mutation$PutUserData$Widget
    extends graphql_flutter.Mutation<Mutation$PutUserData> {
  Mutation$PutUserData$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$PutUserData? options,
    required Builder$Mutation$PutUserData builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$PutUserData(),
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

class Mutation$PutUserData$updateUser {
  Mutation$PutUserData$updateUser({
    required this.email,
    required this.id,
    required this.name,
    this.$__typename = 'User',
  });

  factory Mutation$PutUserData$updateUser.fromJson(Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Mutation$PutUserData$updateUser(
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
    if (other is! Mutation$PutUserData$updateUser ||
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

extension UtilityExtension$Mutation$PutUserData$updateUser
    on Mutation$PutUserData$updateUser {
  CopyWith$Mutation$PutUserData$updateUser<Mutation$PutUserData$updateUser>
      get copyWith => CopyWith$Mutation$PutUserData$updateUser(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$PutUserData$updateUser<TRes> {
  factory CopyWith$Mutation$PutUserData$updateUser(
    Mutation$PutUserData$updateUser instance,
    TRes Function(Mutation$PutUserData$updateUser) then,
  ) = _CopyWithImpl$Mutation$PutUserData$updateUser;

  factory CopyWith$Mutation$PutUserData$updateUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PutUserData$updateUser;

  TRes call({
    String? email,
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$PutUserData$updateUser<TRes>
    implements CopyWith$Mutation$PutUserData$updateUser<TRes> {
  _CopyWithImpl$Mutation$PutUserData$updateUser(
    this._instance,
    this._then,
  );

  final Mutation$PutUserData$updateUser _instance;

  final TRes Function(Mutation$PutUserData$updateUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PutUserData$updateUser(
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

class _CopyWithStubImpl$Mutation$PutUserData$updateUser<TRes>
    implements CopyWith$Mutation$PutUserData$updateUser<TRes> {
  _CopyWithStubImpl$Mutation$PutUserData$updateUser(this._res);

  TRes _res;

  call({
    String? email,
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}
