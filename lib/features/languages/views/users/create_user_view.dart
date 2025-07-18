import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class CreateUserView extends StatelessWidget {
  const CreateUserView({super.key});

  @override
  Widget build(BuildContext context) {
    final String createUserMutation = '''
    mutation PostUser(\$name: String!, \$email: String!) {
      createUser(name: \$name, email: \$email) {
        email
        id
        name
      }
    }
    ''';

    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text('Create New User')),
      body: Mutation(
        options: MutationOptions(document: gql(createUserMutation)),
        builder:
            (RunMutation<Object?> runMutation, QueryResult<Object?>? result) {
          if (result == null) return Text('Result is null');

          if (result.hasException) {
            final exception = result.exception.toString();
            debugPrint('this is the mutation exception == $exception');
            return Text(exception);
          }

          if (result.isLoading) {
            return Center(child: const Text('Loading'));
          }
          return Column(
            spacing: 20,
            children: [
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
                    'name': nameController.text,
                    'email': emailController.text,
                  });
                },
                child: Text('Create New'),
              ),
            ],
          );
        },
      ),
    );
  }
}
