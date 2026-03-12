import 'package:flutter/material.dart';
import '../models/post.dart';
import 'detail_page.dart';
import 'login_page.dart';

class ListPage extends StatelessWidget {
  // 1. Siapin variabel buat nangkep username dari halaman login
  final String username;

  // 2. Wajibin variabelnya diisi pas halaman ini dipanggil
  const ListPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post List'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          // 2. Icon Logout (Paling Kanan)
          IconButton(
            icon: const Icon(Icons.logout, size: 28),
            color: Colors.redAccent, // Kasih warna merah biar jelas ini tombol keluar
            onPressed: () {
              // Menghapus semua riwayat halaman dan buka LoginPage
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
                (Route<dynamic> route) => false, // Perintah buat ngehancurin semua tumpukan halaman sebelumnya
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Biar teksnya rata kiri
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Selamat Datang, $username!', // Nampilin nama dari login
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: dummyPostLists.length,
              itemBuilder: (context, index) {
                final postt = dummyPostLists[index];
                return ListItemCard(postt: postt);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ListItemCard extends StatefulWidget {
  final PostList postt;

  const ListItemCard({super.key, required this.postt});

  @override
  State<ListItemCard> createState() => _ListItemCardState();
}

class _ListItemCardState extends State<ListItemCard> {
  late int currentUpvotes;
  late int currentDownvotes;
  bool isUpvoted = false;
  bool isDownvoted = false;

  @override
  void initState() {
    super.initState();
    currentUpvotes = widget.postt.upvotes;
    currentDownvotes = widget.postt.downvotes;
  }

  void _toggleUpvote() {
    setState(() {
      if (isUpvoted) {
        currentUpvotes--;
        isUpvoted = false;
      } else {
        currentUpvotes++;
        isUpvoted = true;

        if (isDownvoted) {
          currentDownvotes--;
          isDownvoted = false;
        }
      }
    });
  }

  void _toggleDownvote() {
    setState(() {
      if (isDownvoted) {
        currentDownvotes--;
        isDownvoted = false;
      } else {
        currentDownvotes++;
        isDownvoted = true;

        if (isUpvoted) {
          currentUpvotes--;
          isUpvoted = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(postt: widget.postt),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Diposting oleh ${widget.postt.username}',
                style: const TextStyle(
                  fontSize: 16, 
                  fontStyle: FontStyle.italic, 
                  color: Colors.blueAccent
                ),
              ),
            ),
            Image.network(
              widget.postt.imageUrl,
              height: 200, 
              width: double.infinity, 
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 200,
                  width: double.infinity,
                  color: const Color(0xFF1B2838),
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  width: double.infinity,
                  color: const Color(0xFF1B2838),
                  child: const Icon(
                    Icons.broken_image,
                    color: Colors.white54,
                    size: 50,
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.postt.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    widget.postt.content,
                    style: const TextStyle(
                      fontSize: 16, 
                      color: Colors.black87,
                    ),
                    maxLines: 2, 
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: _toggleUpvote,
                        borderRadius: BorderRadius.circular(20),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Row(
                            children: [
                              Icon(
                                isUpvoted ? Icons.thumb_up : Icons.thumb_up_alt_outlined, 
                                color: isUpvoted ? Colors.orange : Colors.grey, 
                                size: 24
                              ),
                              const SizedBox(width: 8),
                              Text(
                                currentUpvotes.toString(),
                                style: TextStyle(
                                  fontSize: 16, 
                                  fontWeight: FontWeight.bold,
                                  color: isUpvoted ? Colors.orange : Colors.black87
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 24), 
                
                      InkWell(
                        onTap: _toggleDownvote,
                        borderRadius: BorderRadius.circular(20),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Row(
                            children: [
                              Icon(
                                isDownvoted ? Icons.thumb_down : Icons.thumb_down_alt_outlined, 
                                color: isDownvoted ? Colors.blue : Colors.grey, 
                                size: 24
                              ),
                              const SizedBox(width: 8),
                              Text(
                                currentDownvotes.toString(),
                                style: TextStyle(
                                  fontSize: 16, 
                                  fontWeight: FontWeight.bold,
                                  color: isDownvoted ? Colors.blue : Colors.black87
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}