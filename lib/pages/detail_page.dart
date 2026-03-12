import 'package:flutter/material.dart';
import '../models/post.dart';

class DetailPage extends StatelessWidget {
  final PostList postt;

  const DetailPage({super.key, required this.postt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Postingan"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              postt.imageUrl,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 400,
                child: Center(child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    postt.title,
                    style: const TextStyle(
                      color: Colors.black87, 
                      fontSize: 26, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 8),

                  // 3. Username
                  Text(
                    'Diposting oleh ${postt.username}',
                    style: const TextStyle(
                      fontSize: 16, 
                      fontStyle: FontStyle.italic, 
                      color: Colors.blueAccent
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    postt.content,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 24),
                  
                  const Divider(thickness: 1),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.thumb_up, color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        postt.upvotes.toString(),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 24), 
                      const Icon(Icons.thumb_down, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        postt.downvotes.toString(),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 6. List Comments
                  const Text(
                    'Komentar:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...postt.comments.map((comment) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.comment, size: 18, color: Colors.grey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            comment,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  )),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final messenger = ScaffoldMessenger.of(context);
                        Navigator.pop(context);
                        
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text('Kamu menyukai postingan: ${postt.title}!'),
                            backgroundColor: Colors.green, 
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 2), 
                          ),
                        );
                      },
                      icon: const Icon(Icons.thumb_up_alt_outlined),
                      label: const Text('Upvote Postingan', style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, 
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24), 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}