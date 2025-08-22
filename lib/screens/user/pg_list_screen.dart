import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../theme/app_colors.dart';
import 'pg_details_screen.dart';

class PGListScreen extends StatefulWidget {
  const PGListScreen({super.key});

  @override
  State<PGListScreen> createState() => _PGListScreenState();
}

class _PGListScreenState extends State<PGListScreen> {
  List<Map<String, dynamic>> pgList = [];
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    fetchPGHostels();
  }

  Future<void> fetchPGHostels() async {
    setState(() {
      isLoading = true;
      error = '';
    });
    try {
      // Replace with your actual API endpoint URL
      final response = await http.post(
        Uri.parse(
          'https://indiawebdesigns.in/app/pgfinder/user-app/get_pg_hostels.php',
        ),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          pgList = List<Map<String, dynamic>>.from(data['pg_hostels']);
        } else {
          error = data['message'] ?? 'Failed to fetch data';
        }
      } else {
        error = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      error = 'Error: $e';
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PG Hostel List'),
        backgroundColor: AppColors.primaryBlue,
      ),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : error.isNotEmpty
              ? Center(child: Text(error))
              : pgList.isEmpty
              ? const Center(child: Text('No PG hostels found.'))
              : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: pgList.length,
                separatorBuilder:
                    (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final pg = pgList[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(20),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          pg['image'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        pg['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pg['location'],
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '₹${pg['price']} / month',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              Text(
                                pg['rating'].toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              pg['type'],
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PGDetailsScreen(),
                            settings: RouteSettings(arguments: pg),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
    );
  }
}
