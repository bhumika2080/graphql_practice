import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class EditUserView extends StatelessWidget {
  final String userId;

  const EditUserView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();

    final String updateUserMutation = '''
    mutation Mutation(\$updateUserId: ID!, \$name: String) {
      updateUser(id: \$updateUserId, name: \$name) {
        email
        id
        name
      }
    }
    ''';

    return Scaffold(
      appBar: AppBar(
        title: Text('User Mutation'),
      ),
      body: Mutation<Object?>(
        options: MutationOptions<Object?>(
          document: gql(updateUserMutation),
          onCompleted: (data) => debugPrint('Success: $data'),
          onError: (error) => debugPrint('Error: $error'),
        ),
        builder:
            (RunMutation<Object?> runMutation, QueryResult<Object?>? result) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Text('User Data: ${result?.data?.toString() ?? 'No data'}'),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                ElevatedButton(
                  onPressed: () {
                    runMutation({
                      'updateUserId': userId,
                      'name': nameController.text,
                    });
                  },
                  child: Text('Update User'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
