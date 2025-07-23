import 'package:flutter/material.dart';
import 'package:graphql_countries/graphql/users/operations/mutation/update_user.graphql.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class EditUserView extends StatelessWidget {
  final String userId;

  const EditUserView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('User Mutation'),
      ),
      body: Mutation$PutUserData$Widget(
        options: WidgetOptions$Mutation$PutUserData(
          onCompleted: (dynamic data, Mutation$PutUserData? parsedData) =>
              debugPrint('Success: $data'),
          onError: (error) => debugPrint('Error: $error'),
        ),
        builder: (RunMutation$Mutation$PutUserData runMutation,
            QueryResult<Object?>? result) {
          if (result == null) return Text('Result is null');

          if (result.hasException) {
            final exception = result.exception.toString();
            debugPrint('this is the mutation exception == $exception');
            return Text(exception);
          }

          if (result.isLoading) {
            return Center(child: const Text('Loading'));
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Text('User Data: ${result.data?.toString() ?? 'No data'}'),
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
                    runMutation(Variables$Mutation$PutUserData(
                      updateUserId: userId,
                      name: nameController.text,
                      email: emailController.text,
                    ));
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
