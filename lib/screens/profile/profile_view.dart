import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar & username
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(Icons.person, size: 55, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => Text(
                      controller.username.value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 40, thickness: 1.5),

            // Kesan
            _sectionTitle('Kesan:'),
            const SizedBox(height: 6),
            _sectionContent(
              'Belajar Flutter dengan GetX dan Hive ternyata sangat menyenangkan dan kodenya rapi!',
            ),

            const SizedBox(height: 16),

            // Pesan
            _sectionTitle('Pesan:'),
            const SizedBox(height: 6),
            _sectionContent(
              'Terus semangat belajar ngoding. Error adalah guru terbaik kita.',
            ),

            const SizedBox(height: 16),

            // Kritik
            _sectionTitle('Kritik:'),
            const SizedBox(height: 6),
            _sectionContent(
              'Belajar Flutter dengan GetX dan Hive ternyata sangat menyenangkan dan kodenya rapi!',
            ),

            const SizedBox(height: 16),

            // Saran
            _sectionTitle('Saran:'),
            const SizedBox(height: 6),
            _sectionContent(
              'Terus semangat belajar ngoding. Error adalah guru terbaik kita.',
            ),

            const SizedBox(height: 40),

            // Logout button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: controller.logout,
                icon: const Icon(Icons.logout),
                label: const Text('Logout', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  Widget _sectionContent(String content) {
    return Text(content, style: const TextStyle(fontSize: 15));
  }
}
