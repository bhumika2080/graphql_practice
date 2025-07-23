import 'package:flutter/material.dart';
import 'package:graphql_countries/graphql/users/operations/mutation/create_post.graphql.dart';
import 'package:graphql_countries/graphql/users/operations/query/posts_list.graphql.dart';
import 'package:graphql_countries/graphql/users/operations/subscription/posts_stream.graphql.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:provider/provider.dart';

class PostsView extends StatefulWidget {
  const PostsView({super.key});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  List posts = [];

  @override
  Widget build(BuildContext context) {
    final usersClient = Provider.of<ValueNotifier<GraphQLClient>>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
                context: context,
                enableDrag: true,
                isScrollControlled: true,
                builder: (context) {
                  final TextEditingController titleController =
                      TextEditingController();
                  final TextEditingController contentController =
                      TextEditingController();
                  final TextEditingController authorIdController =
                      TextEditingController();

                  return Padding(
                    padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom),
                    child: GraphQLProvider(
                      client: usersClient,
                      child: Mutation$PostNewPost$Widget(
                        options: WidgetOptions$Mutation$PostNewPost(
                          onCompleted: (data, parsedData) {
                            Navigator.pop(context);
                            debugPrint('created post: $data');
                          },
                          onError: (e) => debugPrint('error creating post: $e'),
                        ),
                        builder: (RunMutation$Mutation$PostNewPost runMutation,
                                QueryResult<Object?>? queryResult) =>
                            Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Create Post'),
                            TextField(
                              controller: titleController,
                              decoration: InputDecoration(labelText: 'Title'),
                            ),
                            TextField(
                              controller: contentController,
                              decoration: InputDecoration(labelText: 'Content'),
                            ),
                            TextField(
                              controller: authorIdController,
                              decoration:
                                  InputDecoration(labelText: 'Author Id'),
                            ),
                            ElevatedButton(
                                onPressed: () => runMutation(
                                    Variables$Mutation$PostNewPost(
                                        title: titleController.text,
                                        content: contentController.text,
                                        authorId: authorIdController.text)),
                                child: Text('Post Post'))
                          ],
                        ),
                      ),
                    ),
                  );
                });
          },
          shape: CircleBorder(),
          child: Icon(Icons.add_circle_outline_rounded)),
      body: Query$GetPosts$Widget(
        options: Options$Query$GetPosts(
          fetchPolicy: FetchPolicy.cacheAndNetwork,
        ),
        builder: (QueryResult<Query$GetPosts> queryResult,
            {VoidCallback? refetch, FetchMore? fetchMore}) {
          if (queryResult.isLoading && queryResult.data == null) {
            return Center(child: CircularProgressIndicator());
          }

          if (queryResult.hasException) {
            debugPrint('Error loading posts: ${queryResult.exception}');
            return Center(
                child: Text('Error loading posts: ${queryResult.exception}'));
          }

          if (queryResult.parsedData != null && posts.isEmpty) {
            final queryPosts = queryResult.parsedData!.posts;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {
                posts = queryPosts;
              });
            });
          }

          return Subscription$StreamPostUpdates$Widget(
            options: Options$Subscription$StreamPostUpdates(),
            builder: (subscriptionResult) {
              if (subscriptionResult.hasException) {
                debugPrint(
                    'Subscription error: ${subscriptionResult.exception}');
              }

              if (subscriptionResult.isLoading) {
                debugPrint('Subscription connecting...');
              }

              final parsedPostUpdate = subscriptionResult.parsedData;

              if (parsedPostUpdate?.postAdded != null) {
                final newPost = parsedPostUpdate!.postAdded;
                if (!posts.any((p) => p.id == newPost.id)) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    setState(() {
                      posts = [...posts, newPost];
                    });
                  });
                }
              }

              return posts.isEmpty
                  ? Center(child: Text('No posts yet'))
                  : ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        return Card(
                          margin: EdgeInsets.all(8),
                          child: ListTile(
                            title: Text(post.title),
                            subtitle: Text(post.content),
                            trailing: Text(post.author.name),
                          ),
                        );
                      },
                    );
            },
          );
        },
      ),
    );
  }
}
