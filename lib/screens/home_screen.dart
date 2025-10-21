import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/campsite_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              title: const Text('Zelkova Camping'),
              pinned: true,
              floating: true,
              forceElevated: innerBoxIsScrolled,
            ),
          ];
        },
        body: Consumer<CampsiteProvider>(
          builder: (context, provider, child) {
            return ListView(
              children: [
                _buildBannerSection(),
                _buildRecommendationSection(provider),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBannerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Promotional Banners',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: PageView(
            children: [
              _buildBannerItem(Colors.blue),
              _buildBannerItem(Colors.green),
              _buildBannerItem(Colors.orange),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBannerItem(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      color: color,
      child: const Center(
        child: Text(
          'Banner',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }

  Widget _buildRecommendationSection(CampsiteProvider provider) {
    final recommendations = provider.featuredCampsites;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            '추천 캠핑 타입',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recommendations.length,
                itemBuilder: (context, index) {
                  final item = recommendations[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: ListTile(
                      leading: Image.network(item.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text('Rating: ${item.rating}'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        // Navigate to details screen
                      },
                    ),
                  );
                },
              ),
      ],
    );
  }
}