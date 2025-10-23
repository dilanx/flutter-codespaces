import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/models/camping_type.dart';
import 'package:flutter_app/providers/campsite_provider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class DetailsScreen extends StatefulWidget {
  final String campingTypeId;

  const DetailsScreen({super.key, required this.campingTypeId});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final campsite =
        Provider.of<CampsiteProvider>(context, listen: false).findById(widget.campingTypeId);

    return Scaffold(
      appBar: AppBar(
        title: Text(campsite?.name ?? 'Camping Details'),
      ),
      body: campsite == null
          ? const Center(
              child: Text('Campsite not found!'),
            )
          : _buildCampsiteDetails(campsite),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navigate to BookingScreen
        },
        label: const Text('Book Now'),
        icon: const Icon(Icons.calendar_today),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildCampsiteDetails(CampingType campsite) {
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CachedNetworkImage(
            imageUrl: campsite.imageUrl,
            fit: BoxFit.cover,
            height: 250,
            placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => const Icon(Icons.error, size: 50),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campsite.name,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    RatingBarIndicator(
                      rating: campsite.rating,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      itemCount: 5,
                      itemSize: 20.0,
                      direction: Axis.horizontal,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${campsite.rating} (${campsite.reviews.length} reviews)',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  '${currencyFormat.format(campsite.price)} / night',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Theme.of(context).primaryColor),
                ),
                const SizedBox(height: 16),
                Text(
                  campsite.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'Location',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Text(
                      'Naver Map Placeholder',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'Reviews',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                // Add review list here later
                const SizedBox(height: 80), // Space for the floating action button
              ],
            ),
          ),
        ],
      ),
    );
  }
}
