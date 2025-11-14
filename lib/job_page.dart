import 'package:flutter/material.dart';

// --- Job Model ---
class Job {
  final String title;
  final String company;
  final String type;
  final String location;
  final String salary;
  final String deadline;
  final String description;
  final String imagePath;

  const Job({
    required this.title,
    required this.company,
    required this.type,
    required this.location,
    required this.salary,
    required this.deadline,
    required this.description,
    required this.imagePath,
  });
}

// --- Sample Job Data ---
final List<Job> jobList = const [
  Job(
    title: "UI/UX Designer",
    company: "Bkash Ltd.",
    type: "Full Time",
    location: "Dhaka, Bangladesh",
    salary: "৳80,000/month",
    deadline: "30 Nov 2025",
    description:
    "Design user-friendly digital experiences, create wireframes, prototypes and collaborate with developers.",
    imagePath: "assets/images/bkash.png",
  ),
  Job(
    title: "Flutter Developer",
    company: "Pathao",
    type: "Remote",
    location: "Anywhere (Remote)",
    salary: "৳70,000/month",
    deadline: "10 Dec 2025",
    description:
    "Build and maintain cross-platform mobile apps using Flutter. Work with REST APIs & state management.",
    imagePath: "assets/images/flutter.jpeg",
  ),
  Job(
    title: "Data Analyst",
    company: "Grameenphone",
    type: "Hybrid",
    location: "Dhaka, Bangladesh",
    salary: "৳65,000/month",
    deadline: "20 Dec 2025",
    description:
    "Analyze business data with SQL, Python, and dashboards. Provide insights for decision making.",
    imagePath: "assets/images/remote.png",
  ),
  Job(
    title: "Digital Marketer",
    company: "Sheba.xyz",
    type: "Full Time",
    location: "Chattogram, Bangladesh",
    salary: "৳55,000/month",
    deadline: "25 Dec 2025",
    description:
    "Develop marketing strategies, run ads, manage SEO/SEM and improve customer engagement.",
    imagePath: "assets/images/pathao.png",
  ),
  Job(
    title: "Content Writer",
    company: "TechTonic Ltd.",
    type: "Part Time",
    location: "Remote",
    salary: "৳25,000/month",
    deadline: "05 Dec 2025",
    description:
    "Write articles, blogs & social media content. Collaborate with design & marketing team.",
    imagePath: "assets/images/bkash.png",
  ),
];

// --- Job Page ---
class JobPage extends StatelessWidget {
  const JobPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 2;
    if (screenWidth > 1200) {
      crossAxisCount = 4;
    } else if (screenWidth > 900) {
      crossAxisCount = 3;
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 3,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Job Opportunities",
          style: TextStyle(
            color: Colors.teal,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: GridView.builder(
          itemCount: jobList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            return JobCard(job: jobList[index]);
          },
        ),
      ),
    );
  }
}

// --- Job Card ---
class JobCard extends StatelessWidget {
  final Job job;
  const JobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => JobDetailPage(job: job)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            // --- Bigger Image ---
            Container(
              height: 130,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Image.asset(
                job.imagePath,
                fit: BoxFit.contain,
              ),
            ),

            // --- Job Info ---
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              child: Column(
                children: [
                  Text(
                    job.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    job.company,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      job.type,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Job Detail Page ---
class JobDetailPage extends StatelessWidget {
  final Job job;
  const JobDetailPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 2,
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
        title: Text(job.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    job.imagePath,
                    height: 150,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  job.company,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  job.title,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                Text("📍 Location: ${job.location}",
                    style: const TextStyle(color: Colors.grey)),
                Text("💼 Job Type: ${job.type}",
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                Text("💰 Salary: ${job.salary}",
                    style: const TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text("⏳ Deadline: ${job.deadline}",
                    style: const TextStyle(color: Colors.redAccent)),
                const SizedBox(height: 16),
                Text(
                  job.description,
                  style: const TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 20),

                // Apply Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Applied Successfully!")));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      "Apply Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
