// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetPosts {
  Query$GetPosts({
    required this.posts,
    this.$__typename = 'Query',
  });

  factory Query$GetPosts.fromJson(Map<String, dynamic> json) {
    final l$posts = json['posts'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts(
      posts: (l$posts as List<dynamic>)
          .map(
              (e) => Query$GetPosts$posts.fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetPosts$posts> posts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$posts = posts;
    _resultData['posts'] = l$posts.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$posts = posts;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$posts.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$posts = posts;
    final lOther$posts = other.posts;
    if (l$posts.length != lOther$posts.length) {
      return false;
    }
    for (int i = 0; i < l$posts.length; i++) {
      final l$posts$entry = l$posts[i];
      final lOther$posts$entry = lOther$posts[i];
      if (l$posts$entry != lOther$posts$entry) {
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

extension UtilityExtension$Query$GetPosts on Query$GetPosts {
  CopyWith$Query$GetPosts<Query$GetPosts> get copyWith =>
      CopyWith$Query$GetPosts(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPosts<TRes> {
  factory CopyWith$Query$GetPosts(
    Query$GetPosts instance,
    TRes Function(Query$GetPosts) then,
  ) = _CopyWithImpl$Query$GetPosts;

  factory CopyWith$Query$GetPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts;

  TRes call({
    List<Query$GetPosts$posts>? posts,
    String? $__typename,
  });
  TRes posts(
      Iterable<Query$GetPosts$posts> Function(
              Iterable<CopyWith$Query$GetPosts$posts<Query$GetPosts$posts>>)
          _fn);
}

class _CopyWithImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithImpl$Query$GetPosts(
    this._instance,
    this._then,
  );

  final Query$GetPosts _instance;

  final TRes Function(Query$GetPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? posts = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetPosts(
        posts: posts == _undefined || posts == null
            ? _instance.posts
            : (posts as List<Query$GetPosts$posts>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes posts(
          Iterable<Query$GetPosts$posts> Function(
                  Iterable<CopyWith$Query$GetPosts$posts<Query$GetPosts$posts>>)
              _fn) =>
      call(
          posts: _fn(_instance.posts.map((e) => CopyWith$Query$GetPosts$posts(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithStubImpl$Query$GetPosts(this._res);

  TRes _res;

  call({
    List<Query$GetPosts$posts>? posts,
    String? $__typename,
  }) =>
      _res;

  posts(_fn) => _res;
}

const documentNodeQueryGetPosts = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetPosts'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'posts'),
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
Query$GetPosts _parserFn$Query$GetPosts(Map<String, dynamic> data) =>
    Query$GetPosts.fromJson(data);
typedef OnQueryComplete$Query$GetPosts = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetPosts?,
);

class Options$Query$GetPosts extends graphql.QueryOptions<Query$GetPosts> {
  Options$Query$GetPosts({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPosts? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetPosts? onComplete,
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
                    data == null ? null : _parserFn$Query$GetPosts(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetPosts,
          parserFn: _parserFn$Query$GetPosts,
        );

  final OnQueryComplete$Query$GetPosts? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetPosts
    extends graphql.WatchQueryOptions<Query$GetPosts> {
  WatchOptions$Query$GetPosts({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPosts? typedOptimisticResult,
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
          document: documentNodeQueryGetPosts,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetPosts,
        );
}

class FetchMoreOptions$Query$GetPosts extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetPosts({required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryGetPosts,
        );
}

extension ClientExtension$Query$GetPosts on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetPosts>> query$GetPosts(
          [Options$Query$GetPosts? options]) async =>
      await this.query(options ?? Options$Query$GetPosts());
  graphql.ObservableQuery<Query$GetPosts> watchQuery$GetPosts(
          [WatchOptions$Query$GetPosts? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetPosts());
  void writeQuery$GetPosts({
    required Query$GetPosts data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation: graphql.Operation(document: documentNodeQueryGetPosts)),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query$GetPosts? readQuery$GetPosts({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryGetPosts)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetPosts.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetPosts> useQuery$GetPosts(
        [Options$Query$GetPosts? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetPosts());
graphql.ObservableQuery<Query$GetPosts> useWatchQuery$GetPosts(
        [WatchOptions$Query$GetPosts? options]) =>
    graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$GetPosts());

class Query$GetPosts$Widget extends graphql_flutter.Query<Query$GetPosts> {
  Query$GetPosts$Widget({
    widgets.Key? key,
    Options$Query$GetPosts? options,
    required graphql_flutter.QueryBuilder<Query$GetPosts> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$GetPosts(),
          builder: builder,
        );
}

class Query$GetPosts$posts {
  Query$GetPosts$posts({
    required this.author,
    required this.content,
    required this.id,
    required this.title,
    this.$__typename = 'Post',
  });

  factory Query$GetPosts$posts.fromJson(Map<String, dynamic> json) {
    final l$author = json['author'];
    final l$content = json['content'];
    final l$id = json['id'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts(
      author: Query$GetPosts$posts$author.fromJson(
          (l$author as Map<String, dynamic>)),
      content: (l$content as String),
      id: (l$id as String),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetPosts$posts$author author;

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
    if (other is! Query$GetPosts$posts || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$GetPosts$posts on Query$GetPosts$posts {
  CopyWith$Query$GetPosts$posts<Query$GetPosts$posts> get copyWith =>
      CopyWith$Query$GetPosts$posts(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPosts$posts<TRes> {
  factory CopyWith$Query$GetPosts$posts(
    Query$GetPosts$posts instance,
    TRes Function(Query$GetPosts$posts) then,
  ) = _CopyWithImpl$Query$GetPosts$posts;

  factory CopyWith$Query$GetPosts$posts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts;

  TRes call({
    Query$GetPosts$posts$author? author,
    String? content,
    String? id,
    String? title,
    String? $__typename,
  });
  CopyWith$Query$GetPosts$posts$author<TRes> get author;
}

class _CopyWithImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithImpl$Query$GetPosts$posts(
    this._instance,
    this._then,
  );

  final Query$GetPosts$posts _instance;

  final TRes Function(Query$GetPosts$posts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? author = _undefined,
    Object? content = _undefined,
    Object? id = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetPosts$posts(
        author: author == _undefined || author == null
            ? _instance.author
            : (author as Query$GetPosts$posts$author),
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

  CopyWith$Query$GetPosts$posts$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Query$GetPosts$posts$author(
        local$author, (e) => call(author: e));
  }
}

class _CopyWithStubImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts(this._res);

  TRes _res;

  call({
    Query$GetPosts$posts$author? author,
    String? content,
    String? id,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetPosts$posts$author<TRes> get author =>
      CopyWith$Query$GetPosts$posts$author.stub(_res);
}

class Query$GetPosts$posts$author {
  Query$GetPosts$posts$author({
    required this.id,
    required this.name,
    this.$__typename = 'User',
  });

  factory Query$GetPosts$posts$author.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts$author(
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
    if (other is! Query$GetPosts$posts$author ||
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

extension UtilityExtension$Query$GetPosts$posts$author
    on Query$GetPosts$posts$author {
  CopyWith$Query$GetPosts$posts$author<Query$GetPosts$posts$author>
      get copyWith => CopyWith$Query$GetPosts$posts$author(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetPosts$posts$author<TRes> {
  factory CopyWith$Query$GetPosts$posts$author(
    Query$GetPosts$posts$author instance,
    TRes Function(Query$GetPosts$posts$author) then,
  ) = _CopyWithImpl$Query$GetPosts$posts$author;

  factory CopyWith$Query$GetPosts$posts$author.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts$author;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetPosts$posts$author<TRes>
    implements CopyWith$Query$GetPosts$posts$author<TRes> {
  _CopyWithImpl$Query$GetPosts$posts$author(
    this._instance,
    this._then,
  );

  final Query$GetPosts$posts$author _instance;

  final TRes Function(Query$GetPosts$posts$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetPosts$posts$author(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetPosts$posts$author<TRes>
    implements CopyWith$Query$GetPosts$posts$author<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts$author(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}
