import 'package:flutter/material.dart';
import 'package:job_app/services/job_data.dart';

import 'widgets/app_bar.dart';
import 'widgets/greet_text.dart';
import 'widgets/job_card.dart';
import 'widgets/job_category.dart';
import 'widgets/job_tile.dart';
import 'widgets/search_filter.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  JobData data = JobData();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppBar(),
                SizedBox(height: 15),
                GreetText(),
                SizedBox(height: 15),
                SearchAndFilter(screenSize: screenSize),
                SizedBox(height: 20),
                JobCategory(type: 'Popular Jobs'),
                SizedBox(height: 20),
                JobCard(data: data),
                SizedBox(height: 20),
                JobCategory(type: 'Recent Jobs'),
                SizedBox(height: 10),
                JobTile(data: data, screenSize: screenSize),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
