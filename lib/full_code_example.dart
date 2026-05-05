import 'package:flutter/material.dart';

void main() => runApp(const StudentCourseApp());

class StudentCourseApp extends StatefulWidget {
  const StudentCourseApp({super.key});

  @override
  State<StudentCourseApp> createState() => _StudentCourseAppState();
}

class _StudentCourseAppState extends State<StudentCourseApp> {
  int selectedIndex = 0;
  final TextEditingController nameController = TextEditingController();
  String greeting = 'Enter your name';
  int fabCounter = 0;

  final List<String> courses = const [
    'Flutter Basics',
    'Dart Programming',
    'UI Design',
    'State Management',
    'Firebase Integration',
    'API Integration',
    'Animations',
    'Testing',
  ];

  final List<Map<String, dynamic>> categories = const [
    {'name': 'Mobile', 'icon': Icons.phone_android, 'color': Colors.red},
    {'name': 'Web', 'icon': Icons.web, 'color': Colors.blue},
    {'name': 'Backend', 'icon': Icons.storage, 'color': Colors.green},
    {'name': 'Database', 'icon': Icons.data_usage, 'color': Colors.orange},
  ];

  void updateGreeting() {
    setState(() {
      if (nameController.text.trim().isEmpty) {
        greeting = 'Please enter your name!';
      } else {
        greeting = 'Hello, ${nameController.text}! Welcome to Student Course App';
      }
    });
  }

  void showAddIdea() {
    setState(() {
      fabCounter++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Course idea added! (${fabCounter} ideas)')),
    );
  }

  void selectMenu(String title) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Navigating to $title')),
    );
  }

  Widget buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // کارت خوش‌آمدگویی با Container، SizedBox، ClipRRect، RichText
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              color: Colors.indigo.shade700,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(fontSize: 24, color: Colors.white),
                      children: [
                        TextSpan(text: 'Welcome to '),
                        TextSpan(
                          text: 'Student Course App',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: '!\n\n'),
                        TextSpan(
                          text: 'Learn Flutter',
                          style: TextStyle(
                            fontSize: 18,
                            fontStyle: FontStyle.italic,
                            color: Colors.yellow,
                          ),
                        ),
                        TextSpan(
                          text: ' and build amazing apps!',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Course Categories',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          // GridView برای دسته‌بندی‌ها
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: categories.map((category) {
              return Container(
                decoration: BoxDecoration(
                  color: (category['color'] as Color).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: category['color'], width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category['icon'], size: 48, color: category['color']),
                    const SizedBox(height: 8),
                    Text(
                      category['name'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: category['color'],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildCoursesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
            ),
            title: Text(
              courses[index],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Tap to enroll'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Enrolled in ${courses[index]}')),
              );
            },
          ),
        );
      },
    );
  }

  Widget buildProfileTab() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: 'Student Name',
              hintText: 'Enter your full name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              prefixIcon: const Icon(Icons.person),
              filled: true,
              fillColor: Colors.grey.shade100,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: updateGreeting,
            icon: const Icon(Icons.send),
            label: const Text('Show Greeting'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              greeting,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [buildHomeTab(), buildCoursesTab(), buildProfileTab()];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Course App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Student Course App'),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Search feature coming soon!')),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No new notifications')),
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.school, size: 45, color: Colors.indigo),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Student Course App',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    Text(
                      'Learn Flutter',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Home'),
                onTap: () => selectMenu('Home'),
              ),
              ListTile(
                leading: const Icon(Icons.book),
                title: const Text('Courses'),
                onTap: () => selectMenu('Courses'),
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Profile'),
                onTap: () => selectMenu('Profile'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => selectMenu('Settings'),
              ),
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('Help'),
                onTap: () => selectMenu('Help'),
              ),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                onTap: () => selectMenu('About'),
              ),
            ],
          ),
        ),
        body: pages[selectedIndex],
        floatingActionButton: FloatingActionButton.extended(
          onPressed: showAddIdea,
          icon: const Icon(Icons.add),
          label: Text('$fabCounter'),
          tooltip: 'Add course idea',
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) => setState(() => selectedIndex = index),
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}