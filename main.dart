import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(WaterGuardianApp());
}

class WaterGuardianApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WaterGuardian',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.teal[50],
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Splash Screen with 3-second delay then navigate to login
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient:
              LinearGradient(colors: [Colors.blue, Colors.teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.water_drop, size: 120, color: Colors.white),
              SizedBox(height: 20),
              Text('WaterGuardian',
                  style: TextStyle(
                      color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Play. Learn. Conserve.',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 22,
                      fontStyle: FontStyle.italic)),
            ],
          ),
        ),
      ),
    );
  }
}

// Login Screen
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _username = '';
  String _password = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('WaterGuardian Login')),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.water_drop, size: 100, color: Colors.teal),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                    labelText: 'Username', border: OutlineInputBorder()),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter username' : null,
                onChanged: (val) => _username = val,
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                    labelText: 'Password', border: OutlineInputBorder()),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter password' : null,
                onChanged: (val) => _password = val,
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _submit,
                child: Text('Login'),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 48)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Updated Home Screen
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // bottom nav selected index
  int selectedIndex = 1;

  final List<Widget> pages = [
    ChallengesScreen(),
    HomePageContent(),
    ProfileScreen(),
  ];

  void onNavTap(int index) {
    if (index == 1) return; // current page, do nothing
    setState(() {
      selectedIndex = index;
      // Navigate to the selected page (except middle is home)
      if (index != 1) {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => pages[index],
            ));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("WaterGuardian Home"),
      ),
      body: HomePageContent(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.teal[50],
        currentIndex: selectedIndex,
        selectedItemColor: Colors.teal[700],
        onTap: onNavTap,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: "Challenges"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        // Center home icon more prominent with bigger icon and selected color
        selectedIconTheme: IconThemeData(size: 36),
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'icon': Icons.info_outline, 'title': 'About', 'color': Colors.blueAccent},
    {'icon': Icons.flag, 'title': 'Challenges', 'color': Colors.teal},
    {'icon': Icons.badge, 'title': 'Badges', 'color': Colors.deepPurple},
    {'icon': Icons.timeline, 'title': 'Water Usage', 'color': Colors.indigo},
    {'icon': Icons.group, 'title': 'Community', 'color': Colors.deepOrange},
    {'icon': Icons.person, 'title': 'Profile', 'color': Colors.pink},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text('Welcome to WaterGuardian',
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: Colors.teal[700])),
        ),
        SizedBox(height: 20),
        Expanded(
          child: GridView.builder(
            itemCount: menuItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 130,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
            ),
            itemBuilder: (context, index) {
              final item = menuItems[index];
              return GestureDetector(
                onTap: () {
                  // Navigate according to the index
                  switch (index) {
                    case 0:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => AboutScreen()));
                      break;
                    case 1:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => ChallengesScreen()));
                      break;
                    case 2:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => BadgesScreen()));
                      break;
                    case 3:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => WaterUsageScreen()));
                      break;
                    case 4:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => CommunityScreen()));
                      break;
                    case 5:
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => ProfileScreen()));
                      break;
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [item['color'], item['color'].withOpacity(0.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: item['color'].withOpacity(0.4),
                          blurRadius: 8,
                          offset: Offset(2, 4)),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item['icon'], size: 50, color: Colors.white),
                      SizedBox(height: 12),
                      Text(item['title'],
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ],
                  ),
                ),
              );
            },
          ),
        )
      ]),
    );
  }
}

// About Screen
class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About WaterGuardian')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('About WaterGuardian',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(
            'Water scarcity affects billions globally. WaterGuardian motivates sustainable habits via gamification, real-time tracking, and community support.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          Text('Our Team',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(
            'K. Harshith\nM. Harshith\nGuided by Mr. P. Suresh Kumar',
            style: TextStyle(fontSize: 16),
          ),
        ]),
      ),
    );
  }
}

// Challenges Screen
class ChallengesScreen extends StatelessWidget {
  final challenges = [
    {'title': 'Reduce Daily Usage by 10%', 'duration': '7 days'},
    {'title': 'Save 20 Liters Today', 'duration': '1 day'},
    {'title': 'Weekly Water Saver', 'duration': '7 days'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Challenges')),
      body: ListView.builder(
        padding: EdgeInsets.all(14),
        itemCount: challenges.length,
        itemBuilder: (context, index) {
          var challenge = challenges[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(Icons.flag_circle, color: Colors.teal),
              title: Text(challenge['title'] as String,
                  style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('Duration: ${challenge['duration'] as String}'),
              trailing: ElevatedButton(
                child: Text('Join'),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}

// Badges Screen
class BadgesScreen extends StatelessWidget {
  final badges = [
    {'name': 'Sprout', 'desc': 'Saved first 50 Liters', 'icon': Icons.eco},
    {'name': 'Wave Rider', 'desc': 'Consistent 7-day saving', 'icon': Icons.water},
    {'name': 'Ocean Guardian', 'desc': 'Top 10 leaderboard', 'icon': Icons.star},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Badges & Rewards')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: badges.map((badge) {
          return Card(
            child: ListTile(
              leading:
                  Icon(badge['icon'] as IconData, color: Colors.teal[700], size: 40),
              title: Text(badge['name'] as String,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text(badge['desc'] as String),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// Water Usage Tracker Screen
class WaterUsageScreen extends StatelessWidget {
  final usageData = [
    {'day': 'Mon', 'liters': 90},
    {'day': 'Tue', 'liters': 75},
    {'day': 'Wed', 'liters': 85},
    {'day': 'Thu', 'liters': 70},
    {'day': 'Fri', 'liters': 80},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Water Usage Tracker')),
      body: ListView.builder(
        padding: EdgeInsets.all(14),
        itemCount: usageData.length,
        itemBuilder: (context, index) {
          var entry = usageData[index];
          return ListTile(
            leading: Icon(Icons.calendar_today, color: Colors.teal[400]),
            title: Text(entry['day'] as String),
            trailing:
                Text('${entry['liters']} Liters', style: TextStyle(fontWeight: FontWeight.w600)),
          );
        },
      ),
    );
  }
}

// Community Screen
class CommunityScreen extends StatelessWidget {
  final leaderboard = [
    {'name': 'Alice', 'points': 1200},
    {'name': 'Bob', 'points': 1100},
    {'name': 'Charlie', 'points': 1050},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Community Leaderboard')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('Community Leaderboard',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 15),
          ...leaderboard.map((user) {
            return ListTile(
              leading:
                  CircleAvatar(child: Text((user['name'] as String)[0]), backgroundColor: Colors.teal[300]),
              title: Text(user['name'] as String),
              trailing: Text('${user['points']} pts'),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// Profile Screen
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User Profile')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('User Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.person, size: 40),
              title: Text('Username: WaterGuardianUser'),
              subtitle: Text('Email: user@example.com'),
            ),
            SizedBox(height: 15),
            ListTile(
              leading: Icon(Icons.lock),
              title: Text('Privacy Settings'),
              subtitle: Text('Manage data sharing and permissions'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
