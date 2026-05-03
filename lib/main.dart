import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
void main() {
  runApp(const OwlSecureApp());
}

class OwlSecureApp extends StatelessWidget {
  const OwlSecureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Owl Secure',
      home: const LoginPage(),
    );
  }
}

//////////////////////////////////////////////////////
// LOGIN PAGE
//////////////////////////////////////////////////////

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF001B5E),
              Color(0xFF240046),
              Color(0xFF5A189A),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const SizedBox(height: 25),

                const Text(
                  "OWL\nSECURE",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    height: 1,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "PGCC Cybersecurity Awareness Hub",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 45),

                const Text(
                  "Create Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                buildField("Full Name"),
                const SizedBox(height: 18),

                buildField("Email"),
                const SizedBox(height: 18),

                buildField("Password"),
                const SizedBox(height: 18),

                buildField("Phone Number"),
                const SizedBox(height: 35),

                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const DashboardPage(userName: 'userName'
                        ),
                      ));
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Colors.white,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const DashboardPage(userName: "Guest"),
                      ),
                    );
                  },
                  child: const Text(
                    "Continue as Guest",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildField(String hint) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white24,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// DASHBOARD PAGE
//////////////////////////////////////////////////////

class DashboardPage extends StatelessWidget {
    final String userName;

  const DashboardPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF240046),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              /////////////////////////////////////
              // TOP HEADER
              /////////////////////////////////////

              Container(
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF2D46FF),
                      Color(0xFFB5179E),
                    ],
                  ),
                ),
                child: Column(
                  children: [

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: const [

                        Text(
                          "PGCC Cyber Security Awareness Hub",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),

                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(
                children: [

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AccountPage(userName: userName),
                        ),
                      );
                    },

                    child: const CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 34,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

                    const SizedBox(height: 18),

                    Row(
                      children: [

                        Expanded(
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(18),
                            ),
                            child: const TextField(
                              decoration: InputDecoration(
                                hintText: "Search",
                                prefixIcon:
                                    Icon(Icons.search),
                                border:
                                    InputBorder.none,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(18),
                          ),
                          child: const Icon(Icons.tune),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /////////////////////////////////////
              // BUTTONS
              /////////////////////////////////////

             Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
             children: [

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DashboardPage(userName: 'userName'
                    ),
                  ));
                },
                child: const Text("Training Lessons"),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MicroLearningPage(),
                    ),
                  );
                },
                child: const Text("Micro Learning"),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReportPage(),
                    ),
                  );
                },
                child: const Text("Report Phishing"),
              ),
            ],
          )

 ,

              /////////////////////////////////////
              // TITLE
              /////////////////////////////////////

              const Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Recommended Module",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              /////////////////////////////////////
              // BIG CARD
              /////////////////////////////////////

              Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: 20),
                height: 170,
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius:
                      BorderRadius.circular(25),
                ),
                child: Stack(
                  children: [

                    const Positioned(
                      top: 20,
                      left: 18,
                      child: Text(
                        "Recognizing\nPhishing 101",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 18,
                      right: 18,
                      child: ElevatedButton(
                        onPressed: () {},
                        child:
                            const Text("START"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /////////////////////////////////////
              // SMALL MODULES
              /////////////////////////////////////

              Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                  children: const [

                    ModuleCard(
                      title: "Device Security",
                      imagePath: "assets/images/ds.webp",
                      description: "Learn how to secure your devices and protect against unauthorized access. ",
                    ),

                    ModuleCard(
                      title:
                          "Password & MFA",
                      imagePath: "assets/images/MFA.jpg",
                      description: "Discover best practices for creating strong passwords and using multi-factor authentication to enhance your online security.",
                    ),

                    ModuleCard(
                      title: "Safe Browsing",
                      imagePath: "assets/images/browsing.jpg",
                      description: "Learn how to browse the internet safely and avoid potential threats.",
                    ),
                

                    ModuleCard(
                      title: "Data Handling and Privacy",
                      imagePath: "assets/images/data_handling.webp",
                      description: "Understand how to handle sensitive data and protect your privacy online.",
                    ),
                    
                    ModuleCard(
                      title: "Recognize Phishing 101",
                      imagePath: "assets/images/phishing.webp",
                      description: "Learn how to identify and avoid phishing scams to protect yourself from cyber threats.",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget topButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// MODULE CARD
//////////////////////////////////////////////////////

class ModuleCard extends StatelessWidget {
  final String title;
  final String imagePath;
final String description;
  const ModuleCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF9D4EDD),
            Color(0xFF4361EE),
          ],
        ),
        borderRadius:
            BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          imagePath,
          height: 130,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
            const SizedBox(height: 10),

      Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 6),

      Text(
        description,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
        ),
      ),

      const Spacer(),

      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          child: const Text("Start"),
        ),
      ),
    ],
  ),
);
}
}
class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF18003A),
      appBar: AppBar(
        title: const Text("Report Phishing"),
        backgroundColor: const Color(0xFF2D46FF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [

            const Text(
              "Want To Report a Phishing Attempt?",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            buildField("Name"),
            buildField("Date of Report"),
            buildField("School Email"),
            buildField("Phone Number"),
            buildField("Role (student, faculty, staff)"),

            const SizedBox(height: 20),

            buildField("Sender Name & Email"),
            buildField("Subject Line"),
            buildField("Suspicious Indicators"),
            buildField("How did you receive it?"),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReportSuccessPage(),
                  ),
                );
              },
                child: const Text(
                  "Submit Report",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
          color: Color.fromARGB(255, 255, 255, 255),
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
          filled: true,
          fillColor: const Color.fromARGB(118, 255, 255, 255),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
class ReportSuccessPage extends StatelessWidget {
  const ReportSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF240046),

      appBar: AppBar(
        title: const Text("Report Submitted"),
        backgroundColor: const Color(0xFF2D46FF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 20),

            const Text(
              "Report Successfully Submitted",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Recommended Next Steps:",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            stepItem("Change your passwords immediately."),
            stepItem("Disconnect your device from the internet."),
            stepItem("Run a malware/virus scan."),
            stepItem("Report the incident to IT support if needed."),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(
                    context,
                    (route) => route.isFirst,
                  );
                },
                child: const Text("Back to Dashboard"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget stepItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class MicroLearningPage extends StatelessWidget {
  const MicroLearningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF240046),
      appBar: AppBar(
        title: const Text("Micro Learning"),
        backgroundColor: const Color(0xFF2D46FF),
      ),

      // 🔥 CHANGE: use ListView instead of Grid
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          videoCard(
            context,
            title: "Public WiFi Safety",
            image: "assets/images/public_wifi_safety.png",
            url: "https://youtu.be/op5mnWLZod8",
          ),

          videoCard(
            context,
            title: "Strong Password Tips",
            image: "assets/images/password.jpg",
            url: "https://youtu.be/h_WZk-_TWh0",
          ),

          videoCard(
            context,
            title: "Identity Theft",
            image: "assets/images/identity.jpg",
            url: "https://youtu.be/93veMK4ZGqg",
          ),

          videoCard(
            context,
            title: "Malware Recognition",
            image: "assets/images/malware.webp",
            url: "https://youtu.be/-eZs8wjjGGE",
          ),
        ],
      ),
    );
  }

  Widget videoCard(
    BuildContext context, {
    required String title,
    required String image,
    required String url,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // IMAGE (tap to zoom)
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FullImagePage(imagePath: image),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                openVideo(url);
              },
              child: const Text("Watch Video"),
            ),
          ),
        ],
      ),
    );
  }
}
Future<void> openVideo(String url) async {
  final Uri videoUrl = Uri.parse(url);

  if (!await launchUrl(videoUrl)) {
    throw Exception('Could not launch $url');
  }
}
class AccountPage extends StatelessWidget {
  final String userName;

  const AccountPage({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF240046),

      appBar: AppBar(
        title: const Text("My Account"),
        backgroundColor: const Color(0xFF2D46FF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [

            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              userName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "PGCC User",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            buildTile(
  context,
  Icons.history,
  "Previous Reports",
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ReportPage(),
      ),
    );
  },
),

buildTile(
  context,
  Icons.school,
  "Modules Completed",
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(userName: '',),
      ),
    );
  },
),

buildTile(
  context,
  Icons.shield,
  "Security Score",
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(userName: '',)
      ),
    );
  },
),

buildTile(
  context,
  Icons.settings,
  "Settings",
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SettingsPage(),
      ),
    );
  },
),

buildTile(
  context,
  Icons.logout,
  "Logout",
  () {
    Navigator.popUntil(context, (route) => route.isFirst);
  },
),
          ],
        ),
      ),
    );
  }
}
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      backgroundColor: const Color(0xFF240046),

      body: ListView(
        children: const [
          ListTile(
            title: Text("Dark Mode", style: TextStyle(color: Colors.white)),
          ),
          ListTile(
            title: Text("Notifications", style: TextStyle(color: Colors.white)),
          ),
          ListTile(
            title: Text("Accessibility Options", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
 Widget buildTile(
  BuildContext context,
  IconData icon,
  String title,
  VoidCallback onTap,
) {
  return Card(
    color: Colors.white10,
    child: ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      trailing: const Icon(Icons.arrow_forward, color: Colors.white),
      onTap: onTap,
    ),
  );
}
class FullImagePage extends StatelessWidget {
  final String imagePath;

  const FullImagePage({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
      ),

      body: Center(
        child: InteractiveViewer(
          child: Image.asset(imagePath),
        ),
      ),
    );
  }
}
class ReportsHistoryPage extends StatelessWidget {
  const ReportsHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Previous Reports")),
      backgroundColor: const Color(0xFF240046),

      body: ListView(
        children: const [
          ListTile(
            title: Text("Fake Amazon Email", style: TextStyle(color: Colors.white)),
            subtitle: Text("March 2", style: TextStyle(color: Colors.white70)),
          ),
          ListTile(
            title: Text("Suspicious Login Page", style: TextStyle(color: Colors.white)),
            subtitle: Text("Feb 28", style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}