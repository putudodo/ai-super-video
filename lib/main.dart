import 'package:flutter/material.dart';

void main() {
  runApp(const AISuperVideo());
}

class AISuperVideo extends StatelessWidget {
  const AISuperVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Super Video',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090B16),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  String selectedStyle = '3D Cartoon';
  String selectedRatio = '16:9';

  final TextEditingController promptController =
      TextEditingController();

  final List<String> styles = [
    '3D Cartoon',
    'Realistic',
    'Anime',
    'Roblox',
    'Fantasy',
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedTab,
          children: [
            buildHome(),
            buildProjects(),
            buildProfile(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF121629),
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.video_library_rounded),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            const Icon(
              Icons.auto_awesome,
              color: Color(0xFFB794FF),
              size: 34,
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'AI SUPER VIDEO',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
            IconButton(
              onPressed: () => showMessage('AI Super Video'),
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF6136C8),
                Color(0xFF202D70),
              ],
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CREATE YOUR MAGIC',
                style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 2,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Ubah Ide Menjadi Video AI!',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Buat cerita, animasi 3D dan video kreatif '
                'dalam satu studio.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Create New Video',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        const Text('Describe your video'),
        const SizedBox(height: 8),
        TextField(
          controller: promptController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Contoh: Petualangan karakter Roblox '
                'di dunia ajaib...',
            filled: true,
            fillColor: const Color(0xFF171B2D),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Choose Video Style',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: styles.map((style) {
            final selected = selectedStyle == style;
            return ChoiceChip(
              label: Text(style),
              selected: selected,
              onSelected: (_) {
                setState(() => selectedStyle = style);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        const Text(
          'Aspect Ratio',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: ['16:9', '9:16', '1:1'].map((ratio) {
            return ChoiceChip(
              label: Text(ratio),
              selected: selectedRatio == ratio,
              onSelected: (_) {
                setState(() => selectedRatio = ratio);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 55,
          child: FilledButton.icon(
            onPressed: () {
              if (promptController.text.trim().isEmpty) {
                showMessage('Masukkan deskripsi video terlebih dahulu');
                return;
              }
              showMessage(
                'Tampilan siap! Mesin AI video perlu dihubungkan '
                'pada tahap berikutnya.',
              );
            },
            icon: const Icon(Icons.auto_awesome),
            label: const Text(
              'GENERATE AI VIDEO',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          'AI Studio Features',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        featureCard(
          Icons.image,
          'Image to Video',
          'Ubah gambar menjadi video.',
        ),
        featureCard(
          Icons.record_voice_over,
          'AI Voice',
          'Tambahkan suara pada cerita.',
        ),
        featureCard(
          Icons.auto_stories,
          'AI Story Maker',
          'Buat cerita dan petualangan.',
        ),
        featureCard(
          Icons.face_retouching_natural,
          'Master Character Lock',
          'Jaga karakter tetap konsisten.',
        ),
      ],
    );
  }

  Widget featureCard(
    IconData icon,
    String title,
    String description,
  ) {
    return Card(
      color: const Color(0xFF171B2D),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFFB794FF),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () => showMessage('$title akan dikembangkan.'),
      ),
    );
  }

  Widget buildProjects() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.video_library, size: 65, color: Colors.deepPurple),
          SizedBox(height: 15),
          Text(
            'My Projects',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Video yang kamu buat akan tampil di sini.'),
        ],
      ),
    );
  }

  Widget buildProfile() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 15),
          Text(
            'AI Super Video User',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Welcome to AI Super Video Studio'),
        ],
      ),
    );
  }
}
