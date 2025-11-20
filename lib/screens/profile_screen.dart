import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: _buildProfileView(context, userProvider),
    );
  }

  Widget _buildProfileView(BuildContext context, UserProvider userProvider) {
    final user = userProvider.user!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(user.profileImageUrl),
          ),
          const SizedBox(height: 20),
          Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 10),
          Text(user.email),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              await userProvider.logout();
              // After logout, the user should be redirected.
              // The listenable in UserProvider will trigger a rebuild,
              // and this widget will show the auth redirect view.
              // For a more immediate effect, we could navigate, but this is cleaner.
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }


}

