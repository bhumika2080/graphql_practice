// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$PostNewPost {
  factory Variables$Mutation$PostNewPost({
    required String title,
    required String content,
    required String authorId,
  }) =>
      Variables$Mutation$PostNewPost._({
        r'title': title,
        r'content': content,
        r'authorId': authorId,
      });

  Variables$Mutation$PostNewPost._(this._$data);

  factory Variables$Mutation$PostNewPost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$title = data['title'];
    result$data['title'] = (l$title as String);
    final l$content = data['content'];
    result$data['content'] = (l$content as String);
    final l$authorId = data['authorId'];
    result$data['authorId'] = (l$authorId as String);
    return Variables$Mutation$PostNewPost._(result$data);
  }

  Map<String, dynamic> _$data;

  String get title => (_$data['title'] as String);

  String get content => (_$data['content'] as String);

  String get authorId => (_$data['authorId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$title = title;
    result$data['title'] = l$title;
    final l$content = content;
    result$data['content'] = l$content;
    final l$authorId = authorId;
    result$data['authorId'] = l$authorId;
    return result$data;
  }

  CopyWith$Variables$Mutation$PostNewPost<Variables$Mutation$PostNewPost>
      get copyWith => CopyWith$Variables$Mutation$PostNewPost(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostNewPost ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$content = content;
    final lOther$content = other.content;
    if (l$content != lOther$content) {
      return false;
    }
    final l$authorId = authorId;
    final lOther$authorId = other.authorId;
    if (l$authorId != lOther$authorId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$title = title;
    final l$content = content;
    final l$authorId = authorId;
    return Object.hashAll([
      l$title,
      l$content,
      l$authorId,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$PostNewPost<TRes> {
  factory CopyWith$Variables$Mutation$PostNewPost(
    Variables$Mutation$PostNewPost instance,
    TRes Function(Variables$Mutation$PostNewPost) then,
  ) = _CopyWithImpl$Variables$Mutation$PostNewPost;

  factory CopyWith$Variables$Mutation$PostNewPost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostNewPost;

  TRes call({
    String? title,
    String? content,
    String? authorId,
  });
}

class _CopyWithImpl$Variables$Mutation$PostNewPost<TRes>
    implements CopyWith$Variables$Mutation$PostNewPost<TRes> {
  _CopyWithImpl$Variables$Mutation$PostNewPost(
    this._instance,
    this._then,
  );

  final Variables$Mutation$PostNewPost _instance;

  final TRes Function(Variables$Mutation$PostNewPost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? title = _undefined,
    Object? content = _undefined,
    Object? authorId = _undefined,
  }) =>
      _then(Variables$Mutation$PostNewPost._({
        ..._instance._$data,
        if (title != _undefined && title != null) 'title': (title as String),
        if (content != _undefined && content != null)
          'content': (content as String),
        if (authorId != _undefined && authorId != null)
          'authorId': (authorId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$PostNewPost<TRes>
    implements CopyWith$Variables$Mutation$PostNewPost<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostNewPost(this._res);

  TRes _res;

  call({
    String? title,
    String? content,
    String? authorId,
  }) =>
      _res;
}

class Mutation$PostNewPost {
  Mutation$PostNewPost({
    required this.createPost,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PostNewPost.fromJson(Map<String, dynamic> json) {
    final l$createPost = json['createPost'];
    final l$$__typename = json['__typename'];
    return Mutation$PostNewPost(
      createPost: Mutation$PostNewPost$createPost.fromJson(
          (l$createPost as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$PostNewPost$createPost createPost;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createPost = createPost;
    _resultData['createPost'] = l$createPost.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createPost = createPost;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createPost,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostNewPost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createPost = createPost;
    final lOther$createPost = other.createPost;
    if (l$createPost != lOther$createPost) {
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

extension UtilityExtension$Mutation$PostNewPost on Mutation$PostNewPost {
  CopyWith$Mutation$PostNewPost<Mutation$PostNewPost> get copyWith =>
      CopyWith$Mutation$PostNewPost(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$PostNewPost<TRes> {
  factory CopyWith$Mutation$PostNewPost(
    Mutation$PostNewPost instance,
    TRes Function(Mutation$PostNewPost) then,
  ) = _CopyWithImpl$Mutation$PostNewPost;

  factory CopyWith$Mutation$PostNewPost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostNewPost;

  TRes call({
    Mutation$PostNewPost$createPost? createPost,
    String? $__typename,
  });
  CopyWith$Mutation$PostNewPost$createPost<TRes> get createPost;
}

class _CopyWithImpl$Mutation$PostNewPost<TRes>
    implements CopyWith$Mutation$PostNewPost<TRes> {
  _CopyWithImpl$Mutation$PostNewPost(
    this._instance,
    this._then,
  );

  final Mutation$PostNewPost _instance;

  final TRes Function(Mutation$PostNewPost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createPost = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PostNewPost(
        createPost: createPost == _undefined || createPost == null
            ? _instance.createPost
            : (createPost as Mutation$PostNewPost$createPost),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$PostNewPost$createPost<TRes> get createPost {
    final local$createPost = _instance.createPost;
    return CopyWith$Mutation$PostNewPost$createPost(
        local$createPost, (e) => call(createPost: e));
  }
}

class _CopyWithStubImpl$Mutation$PostNewPost<TRes>
    implements CopyWith$Mutation$PostNewPost<TRes> {
  _CopyWithStubImpl$Mutation$PostNewPost(this._res);

  TRes _res;

  call({
    Mutation$PostNewPost$createPost? createPost,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$PostNewPost$createPost<TRes> get createPost =>
      CopyWith$Mutation$PostNewPost$createPost.stub(_res);
}

const documentNodeMutationPostNewPost = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'PostNewPost'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'title')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'content')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'authorId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'createPost'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'title'),
            value: VariableNode(name: NameNode(value: 'title')),
          ),
          ArgumentNode(
            name: NameNode(value: 'content'),
            value: VariableNode(name: NameNode(value: 'content')),
          ),
          ArgumentNode(
            name: NameNode(value: 'authorId'),
            value: VariableNode(name: NameNode(value: 'authorId')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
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
Mutation$PostNewPost _parserFn$Mutation$PostNewPost(
        Map<String, dynamic> data) =>
    Mutation$PostNewPost.fromJson(data);
typedef OnMutationCompleted$Mutation$PostNewPost = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$PostNewPost?,
);

class Options$Mutation$PostNewPost
    extends graphql.MutationOptions<Mutation$PostNewPost> {
  Options$Mutation$PostNewPost({
    String? operationName,
    required Variables$Mutation$PostNewPost variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostNewPost? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PostNewPost? onCompleted,
    graphql.OnMutationUpdate<Mutation$PostNewPost>? update,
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
                    data == null ? null : _parserFn$Mutation$PostNewPost(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPostNewPost,
          parserFn: _parserFn$Mutation$PostNewPost,
        );

  final OnMutationCompleted$Mutation$PostNewPost? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$PostNewPost
    extends graphql.WatchQueryOptions<Mutation$PostNewPost> {
  WatchOptions$Mutation$PostNewPost({
    String? operationName,
    required Variables$Mutation$PostNewPost variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostNewPost? typedOptimisticResult,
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
          document: documentNodeMutationPostNewPost,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$PostNewPost,
        );
}

extension ClientExtension$Mutation$PostNewPost on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$PostNewPost>> mutate$PostNewPost(
          Options$Mutation$PostNewPost options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation$PostNewPost> watchMutation$PostNewPost(
          WatchOptions$Mutation$PostNewPost options) =>
      this.watchMutation(options);
}

class Mutation$PostNewPost$HookResult {
  Mutation$PostNewPost$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$PostNewPost runMutation;

  final graphql.QueryResult<Mutation$PostNewPost> result;
}

Mutation$PostNewPost$HookResult useMutation$PostNewPost(
    [WidgetOptions$Mutation$PostNewPost? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$PostNewPost());
  return Mutation$PostNewPost$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$PostNewPost> useWatchMutation$PostNewPost(
        WatchOptions$Mutation$PostNewPost options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$PostNewPost
    extends graphql.MutationOptions<Mutation$PostNewPost> {
  WidgetOptions$Mutation$PostNewPost({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$PostNewPost? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$PostNewPost? onCompleted,
    graphql.OnMutationUpdate<Mutation$PostNewPost>? update,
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
                    data == null ? null : _parserFn$Mutation$PostNewPost(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationPostNewPost,
          parserFn: _parserFn$Mutation$PostNewPost,
        );

  final OnMutationCompleted$Mutation$PostNewPost? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$PostNewPost
    = graphql.MultiSourceResult<Mutation$PostNewPost> Function(
  Variables$Mutation$PostNewPost, {
  Object? optimisticResult,
  Mutation$PostNewPost? typedOptimisticResult,
});
typedef Builder$Mutation$PostNewPost = widgets.Widget Function(
  RunMutation$Mutation$PostNewPost,
  graphql.QueryResult<Mutation$PostNewPost>?,
);

class Mutation$PostNewPost$Widget
    extends graphql_flutter.Mutation<Mutation$PostNewPost> {
  Mutation$PostNewPost$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$PostNewPost? options,
    required Builder$Mutation$PostNewPost builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$PostNewPost(),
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

class Mutation$PostNewPost$createPost {
  Mutation$PostNewPost$createPost({
    required this.content,
    required this.id,
    required this.title,
    required this.author,
    this.$__typename = 'Post',
  });

  factory Mutation$PostNewPost$createPost.fromJson(Map<String, dynamic> json) {
    final l$content = json['content'];
    final l$id = json['id'];
    final l$title = json['title'];
    final l$author = json['author'];
    final l$$__typename = json['__typename'];
    return Mutation$PostNewPost$createPost(
      content: (l$content as String),
      id: (l$id as String),
      title: (l$title as String),
      author: Mutation$PostNewPost$createPost$author.fromJson(
          (l$author as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String content;

  final String id;

  final String title;

  final Mutation$PostNewPost$createPost$author author;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$content = content;
    _resultData['content'] = l$content;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$author = author;
    _resultData['author'] = l$author.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$content = content;
    final l$id = id;
    final l$title = title;
    final l$author = author;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$content,
      l$id,
      l$title,
      l$author,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostNewPost$createPost ||
        runtimeType != other.runtimeType) {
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
    final l$author = author;
    final lOther$author = other.author;
    if (l$author != lOther$author) {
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

extension UtilityExtension$Mutation$PostNewPost$createPost
    on Mutation$PostNewPost$createPost {
  CopyWith$Mutation$PostNewPost$createPost<Mutation$PostNewPost$createPost>
      get copyWith => CopyWith$Mutation$PostNewPost$createPost(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$PostNewPost$createPost<TRes> {
  factory CopyWith$Mutation$PostNewPost$createPost(
    Mutation$PostNewPost$createPost instance,
    TRes Function(Mutation$PostNewPost$createPost) then,
  ) = _CopyWithImpl$Mutation$PostNewPost$createPost;

  factory CopyWith$Mutation$PostNewPost$createPost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostNewPost$createPost;

  TRes call({
    String? content,
    String? id,
    String? title,
    Mutation$PostNewPost$createPost$author? author,
    String? $__typename,
  });
  CopyWith$Mutation$PostNewPost$createPost$author<TRes> get author;
}

class _CopyWithImpl$Mutation$PostNewPost$createPost<TRes>
    implements CopyWith$Mutation$PostNewPost$createPost<TRes> {
  _CopyWithImpl$Mutation$PostNewPost$createPost(
    this._instance,
    this._then,
  );

  final Mutation$PostNewPost$createPost _instance;

  final TRes Function(Mutation$PostNewPost$createPost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? content = _undefined,
    Object? id = _undefined,
    Object? title = _undefined,
    Object? author = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PostNewPost$createPost(
        content: content == _undefined || content == null
            ? _instance.content
            : (content as String),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        author: author == _undefined || author == null
            ? _instance.author
            : (author as Mutation$PostNewPost$createPost$author),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$PostNewPost$createPost$author<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Mutation$PostNewPost$createPost$author(
        local$author, (e) => call(author: e));
  }
}

class _CopyWithStubImpl$Mutation$PostNewPost$createPost<TRes>
    implements CopyWith$Mutation$PostNewPost$createPost<TRes> {
  _CopyWithStubImpl$Mutation$PostNewPost$createPost(this._res);

  TRes _res;

  call({
    String? content,
    String? id,
    String? title,
    Mutation$PostNewPost$createPost$author? author,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$PostNewPost$createPost$author<TRes> get author =>
      CopyWith$Mutation$PostNewPost$createPost$author.stub(_res);
}

class Mutation$PostNewPost$createPost$author {
  Mutation$PostNewPost$createPost$author({
    required this.id,
    this.$__typename = 'User',
  });

  factory Mutation$PostNewPost$createPost$author.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$PostNewPost$createPost$author(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostNewPost$createPost$author ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$PostNewPost$createPost$author
    on Mutation$PostNewPost$createPost$author {
  CopyWith$Mutation$PostNewPost$createPost$author<
          Mutation$PostNewPost$createPost$author>
      get copyWith => CopyWith$Mutation$PostNewPost$createPost$author(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$PostNewPost$createPost$author<TRes> {
  factory CopyWith$Mutation$PostNewPost$createPost$author(
    Mutation$PostNewPost$createPost$author instance,
    TRes Function(Mutation$PostNewPost$createPost$author) then,
  ) = _CopyWithImpl$Mutation$PostNewPost$createPost$author;

  factory CopyWith$Mutation$PostNewPost$createPost$author.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostNewPost$createPost$author;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$PostNewPost$createPost$author<TRes>
    implements CopyWith$Mutation$PostNewPost$createPost$author<TRes> {
  _CopyWithImpl$Mutation$PostNewPost$createPost$author(
    this._instance,
    this._then,
  );

  final Mutation$PostNewPost$createPost$author _instance;

  final TRes Function(Mutation$PostNewPost$createPost$author) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PostNewPost$createPost$author(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$PostNewPost$createPost$author<TRes>
    implements CopyWith$Mutation$PostNewPost$createPost$author<TRes> {
  _CopyWithStubImpl$Mutation$PostNewPost$createPost$author(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
