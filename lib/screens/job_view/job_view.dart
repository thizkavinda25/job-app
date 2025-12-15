import 'package:flutter/material.dart';
import 'package:job_app/models/job_model.dart';

import 'widgets/bottom_bar.dart';
import 'widgets/cover_info.dart';
import 'widgets/top_cover.dart';

class JobView extends StatefulWidget {
  const JobView({super.key, required this.model});

  final JobModel model;
  @override
  State<JobView> createState() => _JobViewState();
}

class _JobViewState extends State<JobView> {
  final tabBtns = ["Description", "Company", "Reviews"];
  int tabIndex = 0;
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Stack(
        children: [
          Column(
            children: [
              TopCover(screenSize: screenSize),
              CoverInfo(screenSize: screenSize, widget: widget),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: tabBtns.map((e) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        tabIndex = tabBtns.indexOf(e);
                      });
                    },
                    child: Chip(
                      side: BorderSide.none,
                      backgroundColor: tabIndex == tabBtns.indexOf(e)
                          ? Colors.black
                          : Colors.white,
                      label: Text(
                        e,
                        style: TextStyle(
                          color: tabIndex == tabBtns.indexOf(e)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              tabIndex == 0
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 25,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(12),
                        width: screenSize.width,
                        height: 180,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Qualifications',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                          ],
                        ),
                      ),
                    )
                  : tabIndex == 1
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 25,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(12),
                        width: screenSize.width,
                        height: 180,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Company',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                          ],
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 25,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(12),
                        width: screenSize.width,
                        height: 180,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Reviews',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A UI/UX Designer works on both how a product looks (UI) and how it works from a user’s point of view (UX).',
                            ),
                          ],
                        ),
                      ),
                    ),
            ],
          ),
          BottomBar(screenSize: screenSize),
        ],
      ),
    );
  }
}
