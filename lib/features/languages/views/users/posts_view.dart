import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class PostsView extends StatefulWidget {
  const PostsView({super.key});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  List<Map<String, dynamic>> posts = [];

  @override
  Widget build(BuildContext context) {
    final String postsQuery = '''
    query GetPosts {
      posts {
        author {
          id
          name
        }
        content
        id
        title
      }
    }
    ''';

    final String postsSubscription = '''
    subscription StreamPostUpdates {
      postAdded {
        author {
          id
          name
        }
        content
        id
        title
      }
    }
    ''';

    final String createPostMutation = r'''
    mutation PostNewPost($title: String!, $content: String!, $authorId: ID!) {
      createPost(title: $title, content: $content, authorId: $authorId) {
        content
        id
        title
        author {
          id
        }
      }
    }
    ''';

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
                    child: Mutation(
                      // client: usersClient.value,
                      options: MutationOptions(
                        document: gql(createPostMutation),
                        onCompleted: (data) {
                          Navigator.pop(context);
                          debugPrint('created post: $data');
                        },
                        onError: (e) => debugPrint('error creating post: $e'),
                      ),
                      builder: (RunMutation<Object?> runMutation,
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
                            decoration: InputDecoration(labelText: 'Author Id'),
                          ),
                          ElevatedButton(
                              onPressed: () => runMutation({
                                    'title': titleController.text,
                                    'content': contentController.text,
                                    'authorId': authorIdController.text
                                  }),
                              child: Text('Post Post'))
                        ],
                      ),
                    ),
                  );
                });
          },
          shape: CircleBorder(),
          child: Icon(Icons.add_circle_outline_rounded)),
      body: Query(
        options: QueryOptions(document: gql(postsQuery)),
        builder: (QueryResult result,
            {VoidCallback? refetch, FetchMore? fetchMore}) {
          if (result.hasException) {
            return Center(child: Text('Error: ${result.exception.toString()}'));
          }

          if (result.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (result.data != null && posts.isEmpty) {
            posts =
                List<Map<String, dynamic>>.from(result.data!['posts'] ?? []);
          }

          return Column(
            children: [
              Subscription(
                options: SubscriptionOptions(document: gql(postsSubscription)),
                builder: (subscriptionResult) {
                  if (subscriptionResult.hasException) {
                    debugPrint(
                        'Subscription error: ${subscriptionResult.exception}');
                  }

                  if (subscriptionResult.data?['postAdded'] != null) {
                    final newPost = subscriptionResult.data!['postAdded'];
                    if (!posts.any((p) => p['id'] == newPost['id'])) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        setState(() {
                          posts.insert(0, newPost);
                        });
                      });
                    }
                  }

                  return SizedBox.shrink();
                },
              ),
              Expanded(
                child: posts.isEmpty
                    ? Center(child: Text('No posts yet'))
                    : ListView.builder(
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          final post = posts[index];
                          return Card(
                            margin: EdgeInsets.all(8),
                            child: ListTile(
                              title: Text(post['title'] ?? 'No Title'),
                              subtitle: Text(post['content'] ?? 'No content'),
                              trailing:
                                  Text(post['author']?['name'] ?? 'Unknown'),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
