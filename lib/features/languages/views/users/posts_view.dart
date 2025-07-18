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
    subscription AddPost {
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

    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
                context: context,
                enableDrag: true,
                builder: (context) => BottomSheet(
                    onClosing: () {},
                    builder: (context) => Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Create Post'),
                          ],
                        )));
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
