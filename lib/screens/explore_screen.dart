import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/campsite_provider.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Campsites'),
      ),
      body: Consumer<CampsiteProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: provider.campsites.length,
            itemBuilder: (context, index) {
              final campsite = provider.campsites[index];
              return ListTile(
                title: Text(campsite.name),
                subtitle: Text('\$${campsite.price}'),
              );
            },
          );
        },
      ),
    );
  }
}