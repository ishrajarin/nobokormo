import 'package:flutter/material.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final TextEditingController _postController = TextEditingController();
  String? selectedImage; // Placeholder, you can connect image picker later

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          "Create Post",
          style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.teal),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: width > 700 ? width * 0.2 : 16,
          vertical: 20,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // Profile Row
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
                ),
                const SizedBox(width: 12),
                Text(
                  "Jarin",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Text Field
            TextField(
              controller: _postController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Image Add Box
            GestureDetector(
              onTap: () {
                // Add your image picker here
                setState(() {
                  selectedImage = "assets/images/sample.jpg"; // demo
                });
              },
              child: Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: selectedImage == null
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.add_photo_alternate,
                        size: 40, color: Colors.teal),
                    SizedBox(height: 6),
                    Text("Add Photo", style: TextStyle(color: Colors.teal)),
                  ],
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    selectedImage!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Post Button
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_postController.text.isNotEmpty) {
                    _showPostPreview(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Post",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====================
  // POST PREVIEW POPUP
  // ====================

  void _showPostPreview(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Post Preview"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_postController.text),
            const SizedBox(height: 10),
            if (selectedImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(selectedImage!),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Your post has been published!")),
              );
              _postController.clear();
              setState(() => selectedImage = null);
            },
            child: const Text("Publish"),
          ),
        ],
      ),
    );
  }
}
