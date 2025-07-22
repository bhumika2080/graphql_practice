// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Subscription$StreamPostUpdates {
  Subscription$StreamPostUpdates({
    required this.postAdded,
    this.$__typename = 'Subscription',
  });

  factory Subscription$StreamPostUpdates.fromJson(Map<String, dynamic> json) {
    final l$postAdded = json['postAdded'];
    final l$$__typename = json['__typename'];
    return Subscription$StreamPostUpdates(
      postAdded: Subscription$StreamPostUpdates$postAdded.fromJson(
          (l$postAdded as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Subscription$StreamPostUpdates$postAdded postAdded;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postAdded = postAdded;
    _resultData['postAdded'] = l$postAdded.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postAdded = postAdded;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$postAdded,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$StreamPostUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$postAdded = postAdded;
    final lOther$postAdded = other.postAdded;
    if (l$postAdded != lOther$postAdded) {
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

extension UtilityExtension$Subscription$StreamPostUpdates
    on Subscription$StreamPostUpdates {
  CopyWith$Subscription$StreamPostUpdates<Subscription$StreamPostUpdates>
      get copyWith => CopyWith$Subscription$StreamPostUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Subscription$StreamPostUpdates<TRes> {
  factory CopyWith$Subscription$StreamPostUpdates(
    Subscription$StreamPostUpdates instance,
    TRes Function(Subscription$StreamPostUpdates) then,
  ) = _CopyWithImpl$Subscription$StreamPostUpdates;

  factory CopyWith$Subscription$StreamPostUpdates.stub(TRes res) =
      _CopyWithStubImpl$Subscription$StreamPostUpdates;

  TRes call({
    Subscription$StreamPostUpdates$postAdded? postAdded,
    String? $__typename,
  });
  CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> get postAdded;
}

class _CopyWithImpl$Subscription$StreamPostUpdates<TRes>
    implements CopyWith$Subscription$StreamPostUpdates<TRes> {
  _CopyWithImpl$Subscription$StreamPostUpdates(
    this._instance,
    this._then,
  );

  final Subscription$StreamPostUpdates _instance;

  final TRes Function(Subscription$StreamPostUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postAdded = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription$StreamPostUpdates(
        postAdded: postAdded == _undefined || postAdded == null
            ? _instance.postAdded
            : (postAdded as Subscription$StreamPostUpdates$postAdded),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> get postAdded {
    final local$postAdded = _instance.postAdded;
    return CopyWith$Subscription$StreamPostUpdates$postAdded(
        local$postAdded, (e) => call(postAdded: e));
  }
}

class _CopyWithStubImpl$Subscription$StreamPostUpdates<TRes>
    implements CopyWith$Subscription$StreamPostUpdates<TRes> {
  _CopyWithStubImpl$Subscription$StreamPostUpdates(this._res);

  TRes _res;

  call({
    Subscription$StreamPostUpdates$postAdded? postAdded,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> get postAdded =>
      CopyWith$Subscription$StreamPostUpdates$postAdded.stub(_res);
}

const documentNodeSubscriptionStreamPostUpdates = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.subscription,
    name: NameNode(value: 'StreamPostUpdates'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'postAdded'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'author'),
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
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'content'),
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
            name: NameNode(value: 'title'),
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
Subscription$StreamPostUpdates _parserFn$Subscription$StreamPostUpdates(
        Map<String, dynamic> data) =>
    Subscription$StreamPostUpdates.fromJson(data);

class Options$Subscription$StreamPostUpdates
    extends graphql.SubscriptionOptions<Subscription$StreamPostUpdates> {
  Options$Subscription$StreamPostUpdates({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$StreamPostUpdates? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionStreamPostUpdates,
          parserFn: _parserFn$Subscription$StreamPostUpdates,
        );
}

class WatchOptions$Subscription$StreamPostUpdates
    extends graphql.WatchQueryOptions<Subscription$StreamPostUpdates> {
  WatchOptions$Subscription$StreamPostUpdates({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$StreamPostUpdates? typedOptimisticResult,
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
          document: documentNodeSubscriptionStreamPostUpdates,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Subscription$StreamPostUpdates,
        );
}

class FetchMoreOptions$Subscription$StreamPostUpdates
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$StreamPostUpdates(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeSubscriptionStreamPostUpdates,
        );
}

extension ClientExtension$Subscription$StreamPostUpdates
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$StreamPostUpdates>>
      subscribe$StreamPostUpdates(
              [Options$Subscription$StreamPostUpdates? options]) =>
          this.subscribe(options ?? Options$Subscription$StreamPostUpdates());
  graphql.ObservableQuery<
      Subscription$StreamPostUpdates> watchSubscription$StreamPostUpdates(
          [WatchOptions$Subscription$StreamPostUpdates? options]) =>
      this.watchQuery(options ?? WatchOptions$Subscription$StreamPostUpdates());
}

graphql.QueryResult<Subscription$StreamPostUpdates>
    useSubscription$StreamPostUpdates(
            Options$Subscription$StreamPostUpdates options) =>
        graphql_flutter.useSubscription(options);

class Subscription$StreamPostUpdates$Widget
    extends graphql_flutter.Subscription<Subscription$StreamPostUpdates> {
  Subscription$StreamPostUpdates$Widget({
    widgets.Key? key,
    Options$Subscription$StreamPostUpdates? options,
    required graphql_flutter.SubscriptionBuilder<Subscription$StreamPostUpdates>
        builder,
    graphql_flutter.OnSubscriptionResult<Subscription$StreamPostUpdates>?
        onSubscriptionResult,
  }) : super(
          key: key,
          options: options ?? Options$Subscription$StreamPostUpdates(),
          builder: builder,
          onSubscriptionResult: onSubscriptionResult,
        );
}

class Subscription$StreamPostUpdates$postAdded {
  Subscription$StreamPostUpdates$postAdded({
    required this.author,
    required this.content,
    required this.id,
    required this.title,
    this.$__typename = 'Post',
  });

  factory Subscription$StreamPostUpdates$postAdded.fromJson(
      Map<String, dynamic> json) {
    final l$author = json['author'];
    final l$content = json['content'];
    final l$id = json['id'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Subscription$StreamPostUpdates$postAdded(
      author: Subscription$StreamPostUpdates$postAdded$author.fromJson(
          (l$author as Map<String, dynamic>)),
      content: (l$content as String),
      id: (l$id as String),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final Subscription$StreamPostUpdates$postAdded$author author;

  final String content;

  final String id;

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$author = author;
    _resultData['author'] = l$author.toJson();
    final l$content = content;
    _resultData['content'] = l$content;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$author = author;
    final l$content = content;
    final l$id = id;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$author,
      l$content,
      l$id,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$StreamPostUpdates$postAdded ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$author = author;
    final lOther$author = other.author;
    if (l$author != lOther$author) {
      return false;
    }
    final l$content = content;
    final lOther$content = other.content;
    if (l$content != lOther$content) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Subscription$StreamPostUpdates$postAdded
    on Subscription$StreamPostUpdates$postAdded {
  CopyWith$Subscription$StreamPostUpdates$postAdded<
          Subscription$StreamPostUpdates$postAdded>
      get copyWith => CopyWith$Subscription$StreamPostUpdates$postAdded(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> {
  factory CopyWith$Subscription$StreamPostUpdates$postAdded(
    Subscription$StreamPostUpdates$postAdded instance,
    TRes Function(Subscription$StreamPostUpdates$postAdded) then,
  ) = _CopyWithImpl$Subscription$StreamPostUpdates$postAdded;

  factory CopyWith$Subscription$StreamPostUpdates$postAdded.stub(TRes res) =
      _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded;

  TRes call({
    Subscription$StreamPostUpdates$postAdded$author? author,
    String? content,
    String? id,
    String? title,
    String? $__typename,
  });
  CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> get author;
}

class _CopyWithImpl$Subscription$StreamPostUpdates$postAdded<TRes>
    implements CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> {
  _CopyWithImpl$Subscription$StreamPostUpdates$postAdded(
    this._instance,
    this._then,
  );

  final Subscription$StreamPostUpdates$postAdded _instance;

  final TRes Function(Subscription$StreamPostUpdates$postAdded) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? author = _undefined,
    Object? content = _undefined,
    Object? id = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription$StreamPostUpdates$postAdded(
        author: author == _undefined || author == null
            ? _instance.author
            : (author as Subscription$StreamPostUpdates$postAdded$author),
        content: content == _undefined || content == null
            ? _instance.content
            : (content as String),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Subscription$StreamPostUpdates$postAdded$author(
        local$author, (e) => call(author: e));
  }
}

class _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded<TRes>
    implements CopyWith$Subscription$StreamPostUpdates$postAdded<TRes> {
  _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded(this._res);

  TRes _res;

  call({
    Subscription$StreamPostUpdates$postAdded$author? author,
    String? content,
    String? id,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> get author =>
      CopyWith$Subscription$StreamPostUpdates$postAdded$author.stub(_res);
}

class Subscription$StreamPostUpdates$postAdded$author {
  Subscription$StreamPostUpdates$postAdded$author({
    required this.id,
    required this.name,
    this.$__typename = 'User',
  });

  factory Subscription$StreamPostUpdates$postAdded$author.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Subscription$StreamPostUpdates$postAdded$author(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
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
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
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
    if (other is! Subscription$StreamPostUpdates$postAdded$author ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$StreamPostUpdates$postAdded$author
    on Subscription$StreamPostUpdates$postAdded$author {
  CopyWith$Subscription$StreamPostUpdates$postAdded$author<
          Subscription$StreamPostUpdates$postAdded$author>
      get copyWith => CopyWith$Subscription$StreamPostUpdates$postAdded$author(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> {
  factory CopyWith$Subscription$StreamPostUpdates$postAdded$author(
    Subscription$StreamPostUpdates$postAdded$author instance,
    TRes Function(Subscription$StreamPostUpdates$postAdded$author) then,
  ) = _CopyWithImpl$Subscription$StreamPostUpdates$postAdded$author;

  factory CopyWith$Subscription$StreamPostUpdates$postAdded$author.stub(
          TRes res) =
      _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded$author;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$StreamPostUpdates$postAdded$author<TRes>
    implements CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> {
  _CopyWithImpl$Subscription$StreamPostUpdates$postAdded$author(
    this._instance,
    this._then,
  );

  final Subscription$StreamPostUpdates$postAdded$author _instance;

  final TRes Function(Subscription$StreamPostUpdates$postAdded$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription$StreamPostUpdates$postAdded$author(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded$author<TRes>
    implements CopyWith$Subscription$StreamPostUpdates$postAdded$author<TRes> {
  _CopyWithStubImpl$Subscription$StreamPostUpdates$postAdded$author(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}
