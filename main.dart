import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Text to Speech App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final TextEditingController textController = TextEditingController();

  double speechRate = 0.5;
  String selectedLanguage = "en-US";
  int currentIndex = 0;

  // 🔊 Speak Function
  Future<void> speak() async {
    if (textController.text.isNotEmpty) {
      await flutterTts.setLanguage(selectedLanguage);
      await flutterTts.setSpeechRate(speechRate);
      await flutterTts.speak(textController.text);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter some text")),
      );
    }
  }

  // 🛑 Stop Function
  Future<void> stop() async {
    await flutterTts.stop();
  }

  // 🏠 Home UI
  Widget buildHome() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: textController,
            maxLines: 4,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Enter Text",
            ),
          ),
          const SizedBox(height: 20),

          // 🌐 Language Selection
          DropdownButton<String>(
            value: selectedLanguage,
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: "en-US", child: Text("English")),
              DropdownMenuItem(value: "hi-IN", child: Text("Hindi")),
            ],
            onChanged: (value) {
              setState(() {
                selectedLanguage = value!;
              });
            },
          ),

          const SizedBox(height: 20),

          // 🎚 Speech Rate
          const Text("Speech Rate"),
          Slider(
            value: speechRate,
            min: 0.1,
            max: 1.0,
            divisions: 9,
            label: speechRate.toStringAsFixed(1),
            onChanged: (value) {
              setState(() {
                speechRate = value;
              });
            },
          ),

          const SizedBox(height: 20),

          // 🔘 Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: speak,
                icon: const Icon(Icons.volume_up),
                label: const Text("Speak"),
              ),
              ElevatedButton.icon(
                onPressed: stop,
                icon: const Icon(Icons.stop),
                label: const Text("Stop"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ⚙ Settings UI
  Widget buildSettings() {
    return const Center(
      child: Text(
        "Settings Page",
        style: TextStyle(fontSize: 20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔷 AppBar
      appBar: AppBar(
        title: const Text("Text to Speech"),
        centerTitle: true,
      ),

      // 📂 Drawer
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
            ),
          ],
        ),
      ),

      // 🔻 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),

      // 🔄 Page Switch
      body: currentIndex == 0 ? buildHome() : buildSettings(),
    );
  }
}