import 'package:flutter/material.dart';

import '../../../services/job_data.dart';
import '../../job_view/job_view.dart';

class JobTile extends StatelessWidget {
  const JobTile({super.key, required this.data, required this.screenSize});

  final JobData data;
  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(data.getJobData().length, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => JobView(model: data.getJobData()[index],)),
              );
            },
            child: Container(
              width: screenSize.width,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(data.getJobData()[index].logo),
                ),
                title: Text(
                  data.getJobData()[index].title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Row(
                  children: [
                    Text(
                      data.getJobData()[index].companyName,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10),
                    Text(data.getJobData()[index].type),
                  ],
                ),
                trailing: Text(
                  data.getJobData()[index].time,
                  style: TextStyle(color: Colors.grey.shade800),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
