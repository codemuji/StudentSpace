import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../theme/app_colors.dart';
import 'scholarship_details_screen.dart';

class ScholarshipListScreen extends StatefulWidget {
  const ScholarshipListScreen({super.key});

  @override
  State<ScholarshipListScreen> createState() => _ScholarshipListScreenState();
}

class _ScholarshipListScreenState extends State<ScholarshipListScreen> {
  List<Map<String, dynamic>> scholarships = [];
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    fetchScholarships();
  }

  Future<void> fetchScholarships() async {
    setState(() {
      isLoading = true;
      error = '';
    });
    try {
      // Replace with your actual API endpoint URL
      final response = await http.post(
        Uri.parse(
          'https://indiawebdesigns.in/app/pgfinder/user-app/get_scholarships.php',
        ),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          scholarships = List<Map<String, dynamic>>.from(data['scholarships']);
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
        title: const Text('Available Scholarships'),
        backgroundColor: AppColors.primaryBlue,
      ),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : error.isNotEmpty
              ? Center(child: Text(error))
              : scholarships.isEmpty
              ? const Center(child: Text('No scholarships found.'))
              : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: scholarships.length,
                separatorBuilder:
                    (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final scholarship = scholarships[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(20),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                        child: const Icon(
                          Icons.school,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      title: Text(
                        scholarship['title'] ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(
                        scholarship['description'] ?? '',
                        style: const TextStyle(fontSize: 14),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.primaryBlue,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => const ScholarshipDetailsScreen(),
                              settings: RouteSettings(
                                arguments: {'id': scholarship['id']},
                              ),
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => const ScholarshipDetailsScreen(),
                            settings: RouteSettings(
                              arguments: {'id': scholarship['id']},
                            ),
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
