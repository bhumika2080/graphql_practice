import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:provider/provider.dart';

import 'create_user_view.dart';
import 'edit_user_view.dart';
import 'posts_view.dart';

class UsersView extends StatelessWidget {
  const UsersView({super.key});

  @override
  Widget build(BuildContext context) {
    final usersClient = Provider.of<ValueNotifier<GraphQLClient>>(context);

    final String userListQuery = '''
    query GetUsersQuery{
      users{
        id
        name
        email
      }
    }
    ''';

    return Scaffold(
      appBar: AppBar(
        title: Text('Users\' List'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => GraphQLProvider(
                      client: usersClient,
                      child: CreateUserView(),
                    ))),
        shape: CircleBorder(),
        mini: true,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterTop,
      body: QueryOnClient(
          client: usersClient.value,
          options: QueryOptions(document: gql(userListQuery)),
          builder: (QueryResult result,
              {VoidCallback? refetch, FetchMore? fetchMore}) {
            if (result.hasException) {
              final exception = result.exception.toString();
              debugPrint('this is the exception == $exception');
              return Text(exception);
            }

            if (result.isLoading) {
              return Center(child: const Text('Loading'));
            }

            final userList = result.data?['users'];

            return ListView.builder(
                itemCount: userList.length,
                itemBuilder: (context, index) {
                  final user = userList[index];
                  return Card(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ID: ${user['id']}'),
                            Text('Name: ${user['name']}'),
                            Text('Email: ${user['email']}'),
                          ],
                        ),
                        IconButton.outlined(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => GraphQLProvider(
                                          client: usersClient,
                                          child: EditUserView(
                                              userId: user['id']))));
                            },
                            icon: Icon(Icons.edit))
                      ],
                    ),
                  );
                });
          }),
      bottomNavigationBar: ElevatedButton(
          onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => GraphQLProvider(
                        client: usersClient,
                        child: PostsView(),
                      ))),
          child: Text('See Posts')),
    );
  }
}
