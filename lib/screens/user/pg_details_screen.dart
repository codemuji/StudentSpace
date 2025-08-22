import 'package:flutter/material.dart';
import 'dart:convert';
import '../../theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

import 'book_visit_screen.dart';

class PGDetailsScreen extends StatelessWidget {
  const PGDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pg =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return _PGDetailsContent(pg: pg);
  }
}

class _PGDetailsContent extends StatefulWidget {
  final Map<String, dynamic> pg;

  const _PGDetailsContent({required this.pg});

  @override
  State<_PGDetailsContent> createState() => _PGDetailsContentState();
}

class _PGDetailsContentState extends State<_PGDetailsContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildHeaderSection(),
                _buildTabBar(),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildOverviewTab(),
                      _buildAmenitiesTab(),
                      _buildRulesTab(),
                      _buildReviewsTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomSheet(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView(
              children: [
                Image.network(widget.pg['image'], fit: BoxFit.cover),
                Image.network(
                  'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267',
                  fit: BoxFit.cover,
                ),
                Image.network(
                  'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688',
                  fit: BoxFit.cover,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
            ),
          ],
        ),
      ),
      leading: CircleAvatar(
        backgroundColor: Colors.white,
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      actions: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : Colors.black,
            ),
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
          ),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.pg['name'],
                      style: const TextStyle(
                        fontSize: 20, // Reduced from 24
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 14,
                          color: Colors.grey,
                        ), // Reduced from 16
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            widget.pg['location'],
                            style: const TextStyle(
                              fontSize: 14, // Reduced from 16
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.pg['rating']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.splashGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Monthly Rent',
                      style: TextStyle(
                        fontSize: 12, // Reduced from 14
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${widget.pg['price']}',
                      style: const TextStyle(
                        fontSize: 20, // Reduced from 24
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.pg['type'] ?? 'Single',
                    style: const TextStyle(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey)),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: AppColors.primaryBlue,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.primaryBlue,
        tabs: const [
          Tab(text: 'Overview'),
          Tab(text: 'Amenities'),
          Tab(text: 'Rules'),
          Tab(text: 'Reviews'),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSectionTitle('Description'),
        const SizedBox(height: 8),
        Text(
          widget.pg['description'] ??
              'A comfortable and well-maintained PG accommodation with all essential amenities. Located in a prime area with easy access to public transport, markets, and other facilities.',
          style: const TextStyle(
            fontSize: 14, // Reduced from 16
            color: Colors.grey,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        _buildLocationSection(),
        const SizedBox(height: 24),
        _buildSectionTitle('Owner'),
        const SizedBox(height: 8),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.primaryBlue,
            child: const Icon(Icons.person, color: Colors.white),
          ),
          title: const Text('John Doe'),
          subtitle: const Text('Member since 2022'),
          trailing: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.message),
            label: const Text('Chat'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Location'),
        const SizedBox(height: 8),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map, size: 48, color: Colors.grey[400]),
                const SizedBox(height: 8),
                Text(
                  widget.pg['location'] ??
                      'Location map will be available soon',
                  style: TextStyle(color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmenitiesTab() {
    // Handle amenities as either List or JSON string
    dynamic amenitiesRaw = widget.pg['amenities'];
    List<String> amenities = [];
    if (amenitiesRaw is String) {
      try {
        final decoded = jsonDecode(amenitiesRaw);
        if (decoded is List) {
          amenities = List<String>.from(decoded);
        }
      } catch (e) {
        amenities = [];
      }
    } else if (amenitiesRaw is List) {
      amenities = List<String>.from(amenitiesRaw);
    }
    final Map<String, IconData> amenityIcons = {
      'WiFi': Icons.wifi,
      'AC': Icons.ac_unit,
      'Food': Icons.restaurant,
      'Laundry': Icons.local_laundry_service,
      'Gym': Icons.fitness_center,
      'Security': Icons.security,
      'Parking': Icons.local_parking,
      'TV': Icons.tv,
      'Power Backup': Icons.power,
      'Hot Water': Icons.hot_tub,
      'Housekeeping': Icons.cleaning_services,
      'CCTV': Icons.videocam,
    };

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: amenityIcons.length,
      itemBuilder: (context, index) {
        final amenity = amenityIcons.keys.elementAt(index);
        final isAvailable = amenities.contains(amenity);
        return Container(
          decoration: BoxDecoration(
            color:
                isAvailable
                    ? AppColors.primaryBlue.withOpacity(0.1)
                    : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                amenityIcons[amenity],
                color: isAvailable ? AppColors.primaryBlue : Colors.grey,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                amenity,
                style: TextStyle(
                  color: isAvailable ? AppColors.primaryBlue : Colors.grey,
                  fontWeight: isAvailable ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRulesTab() {
    final rules = [
      'No smoking inside rooms',
      'Guests allowed only in common areas',
      'Entry time: Before 10:00 PM',
      'Noise restrictions after 11:00 PM',
      'No pets allowed',
      'Monthly rent payment before 5th',
      'One month notice before leaving',
      'ID proof mandatory',
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: rules.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                fontSize: 14, // Reduced from 16
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(rules[index]),
        );
      },
    );
  }

  Widget _buildReviewsTab() {
    final reviews =
        [
          {
            'name': 'Alice Johnson',
            'rating': 4.5,
            'date': '2 months ago',
            'comment':
                'Great place with all necessary amenities. The location is perfect for IT professionals.',
          },
          {
            'name': 'Bob Smith',
            'rating': 5.0,
            'date': '1 month ago',
            'comment':
                'Very clean and well maintained. The staff is helpful and friendly.',
          },
          {
            'name': 'Carol White',
            'rating': 4.0,
            'date': '3 months ago',
            'comment':
                'Good value for money. The food quality could be better though.',
          },
        ].map((r) => Map<String, dynamic>.from(r)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Text(
              'Overall Rating',
              style: TextStyle(
                fontSize: 16, // Reduced from 18
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Text(
              '${widget.pg['rating']}',
              style: const TextStyle(
                fontSize: 20, // Reduced from 24
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
            const Icon(Icons.star, color: Colors.amber),
          ],
        ),
        const SizedBox(height: 16),
        ...reviews
            .map(
              (review) => Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColors.primaryBlue.withOpacity(
                              0.1,
                            ),
                            child: Text(
                              review['name'].toString()[0],
                              style: const TextStyle(
                                fontSize: 14, // Reduced from 16
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  review['name'].toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  review['date'].toString(),
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 11, // Reduced from 12
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${review['rating']}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        review['comment'].toString(),
                        style: const TextStyle(height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16, // Reduced from 20
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Monthly Rent',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  '₹${widget.pg['price']}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  final Uri phoneUri = Uri.parse('tel:917002484119');
                  if (await canLaunchUrl(phoneUri)) {
                    await launchUrl(phoneUri);
                  }
                },
                icon: const Icon(Icons.phone),
                label: const Text('Call'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryBlue,
                  side: const BorderSide(color: AppColors.primaryBlue),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookVisitScreen(pg: widget.pg),
                    ),
                  );
                },
                icon: const Icon(Icons.calendar_today),
                label: const Text('Book Visit'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
