import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart'; // Qalabka faylasha iyo sawirada

// 1. BRAND COLORS
const Color midnightIndigo = Color(0xFF212B42); 
const Color vanillaCream = Color(0xFFF0E7D6);
const Color accentBlue = Color(0xFF4A90E2);

void main() => runApp(const FlashMindApp());

class FlashMindApp extends StatelessWidget {
  const FlashMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlashMind AI',
      theme: ThemeData(scaffoldBackgroundColor: vanillaCream, fontFamily: 'sans-serif'),
      home: const LoginScreen(), 
    );
  }
}

// --- SCREEN 0: LOGIN SCREEN (WITH LOADING) ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  void _handleEnter() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // Jiliin loading ah
    setState(() => _isLoading = false);
    
    if (!mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (context) => const UploadScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', height: 100),
              const SizedBox(height: 10),
              const Text("FLASHMIND", style: TextStyle(letterSpacing: 8, fontWeight: FontWeight.bold, color: midnightIndigo)),
              const SizedBox(height: 50),
              _buildInput("Email Address", Icons.email_outlined),
              const SizedBox(height: 15),
              _buildInput("Password", Icons.lock_outline, isPass: true),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _isLoading ? null : _handleEnter,
                style: ElevatedButton.styleFrom(
                  backgroundColor: midnightIndigo,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: _isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text("ENTER", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String hint, IconData icon, {bool isPass = false}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: TextField(
        obscureText: isPass,
        decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon, color: midnightIndigo), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 15)),
      ),
    );
  }
}

// --- SCREEN 1: UPLOAD SCREEN (WITH FILE PICKER) ---
class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});
  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String _statusText = "Marka file la upload gareeyo";

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'pdf', 'doc'],
    );
    if (result != null) {
      setState(() {
        _statusText = "Faylka la doortay: ${result.files.first.name}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 40),
              Text(_statusText, style: const TextStyle(fontSize: 16, color: Colors.black54)),
              const SizedBox(height: 30),
              _fileTile("biology_notes.pdf", "Processing...", Colors.blue),
              const SizedBox(height: 15),
              _fileTile("note_image.jpg", "Extracting text...", Colors.orange),
              const Spacer(),
              _buildBottomBar(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.menu, color: midnightIndigo),
        Image.asset('assets/images/logo.png', height: 35),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen())),
          child: const CircleAvatar(radius: 18, backgroundColor: midnightIndigo, child: Icon(Icons.person, size: 20, color: Colors.white)),
        ),
      ],
    );
  }

  Widget _fileTile(String name, String status, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          const Icon(Icons.insert_drive_file, color: Colors.grey),
          const SizedBox(width: 15),
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold))),
          Text(status, style: TextStyle(fontSize: 12, color: color)),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: _pickFile, // Batoonka (+) ee sawirka
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade300)),
            child: const Icon(Icons.add, color: midnightIndigo),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(child: TextField(decoration: InputDecoration(hintText: "Send message...", border: InputBorder.none))),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardScreen())),
          child: const CircleAvatar(backgroundColor: midnightIndigo, child: Icon(Icons.arrow_upward, color: Colors.white)),
        ),
      ],
    );
  }
}

// --- SCREEN 2: DASHBOARD SCREEN ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back, color: midnightIndigo)),
                  Image.asset('assets/images/logo.png', height: 35),
                  const Icon(Icons.person_outline),
                ],
              ),
              const SizedBox(height: 30),
              const ListTile(leading: Icon(Icons.search), title: Text("Search decks...")),
              const ListTile(leading: Icon(Icons.play_circle_fill, color: accentBlue), title: Text("Study", style: TextStyle(fontWeight: FontWeight.bold))),
              const Spacer(),
              const Text("Qayb muujinaysa\nflashcards hore\nHistory chat.", style: TextStyle(color: Colors.grey, fontSize: 16)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// --- SCREEN 3: PROFILE SCREEN (EDIT NAME & IMAGE) ---
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = "User Name"; 
  final TextEditingController _nameController = TextEditingController();

  void _saveProfile() {
    setState(() => _userName = _nameController.text.isNotEmpty ? _nameController.text : _userName);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile-ka waa la kaydiyey!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile", style: TextStyle(color: midnightIndigo)), backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: midnightIndigo)),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const CircleAvatar(radius: 60, backgroundColor: Colors.grey, child: Icon(Icons.person, size: 60, color: Colors.white)),
            const SizedBox(height: 30),
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Full Name", hintText: _userName, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(backgroundColor: midnightIndigo, minimumSize: const Size(double.infinity, 55), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              child: const Text("SAVE CHANGES", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}