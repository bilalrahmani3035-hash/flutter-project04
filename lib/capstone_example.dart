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

  Widget buildHomeTab() {
    // TODO: از Container، SizedBox، ClipRRect و RichText استفاده کنید
    return const Center(child: Text('Home Tab'));
  }

  Widget buildCoursesTab() {
    // TODO: از ListView و GridView استفاده کنید
    return const Center(child: Text('Courses Tab'));
  }

  Widget buildProfileTab() {
    // TODO: از TextField استفاده کنید و greeting نمایش دهید
    return const Center(child: Text('Profile Tab'));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [buildHomeTab(), buildCoursesTab(), buildProfileTab()];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Student Course App')),
        drawer: const Drawer(),
        body: pages[selectedIndex],
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) => setState(() => selectedIndex = index),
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