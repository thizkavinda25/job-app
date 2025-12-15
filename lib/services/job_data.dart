import 'package:job_app/models/job_model.dart';

class JobData {
  final google =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZgPn0bupBBdEtRyW-Ojo6aTwkiwsqejob_Q&s';
  final instagram =
      'https://media.licdn.com/dms/image/sync/v2/D5627AQEHhjo4LZB65w/articleshare-shrink_800/articleshare-shrink_800/0/1711104474136?e=2147483647&v=beta&t=SX6eCgZ2FjULY5tmfkiRYctLFlMTMKJCqleJ5QI8MQU';
  final tiktok =
      'https://static1.squarespace.com/static/64c2bb5fb9c4091a2887d6eb/t/64c2c3d1ef465a4aad61987b/1762799754985/';
  final yt =
      'https://thumbs.dreamstime.com/b/amazon-logo-editorial-illustrative-white-background-eps-download-vector-jpeg-banner-ai-amazon-logo-editorial-illustrative-208329107.jpg';
  final uber =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDiQXGMUd-boRykgZmJXW-MG1JD2x8GHwIyw&s';

  List<JobModel> getJobData() {
    List<JobModel> jobs = [
      JobModel(
        title: 'Senior UX Designer',
        type: 'Full Time',
        salary: 'LKR 85,000',
        companyName: '99X',
        logo: google,
        city: 'Colombo',
        time: '7 days left',
      ),

      JobModel(
        title: 'Senior UI Designer',
        type: 'Full Time',
        salary: 'LKR 75,000',
        companyName: 'CodeGen',
        logo: instagram,
        city: 'Galle',
        time: '17 days left',
      ),

      JobModel(
        title: 'Mobile Developer',
        type: 'Part Time',
        salary: 'LKR 95,000',
        companyName: 'Rise Tech',
        logo: tiktok,
        city: 'Kandy',
        time: '27 days left',
      ),

      JobModel(
        title: 'Web Developer',
        type: 'Full Time',
        salary: 'LKR 105,000',
        companyName: 'Amazon',
        logo: yt,
        city: 'Viginia',
        time: '37 days left',
      ),

      JobModel(
        title: 'Software Developer',
        type: 'Full Time',
        salary: 'LKR 55,000',
        companyName: 'Microsoft',
        logo: uber,
        city: 'USA',
        time: '4 days left',
      ),
    ];
    return jobs;
  }
}
