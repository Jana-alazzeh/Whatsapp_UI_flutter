import 'package:flutter/material.dart';
class Updatespage extends StatefulWidget {
  const Updatespage ({super.key});

  @override
  State<Updatespage> createState() => _State();
}

class _State extends State<Updatespage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B22),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121B22),
        elevation: 0,
        title: const Text(
          "Updates",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2C34),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.white54),
                  ),
                ),
              ),
            ),

            // Status Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Status",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildStatusItem("Add status", "assets/images/Untitled design (17).png", isAdd: true),
                  _buildStatusItem("Farah", "assets/images/photo_5917939320541530828_y.jpg"),
                  _buildStatusItem("Rama", "assets/images/photo_5917939320541530832_y.jpg"),
                  _buildStatusItem("Heba", "assets/images/photo_5917939320541530838_y.jpg"),
                ],
              ),
            ),

            // Channels Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Channels",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            _buildChannelItem(
              "Fundev By Coderz",
              "🚀",
              "01/07/2025",
              "assets/images/OIP.webp",
              badge: "4",
            ),
            _buildChannelItem(
              "Anas Al-Sharif",
              "عاجل ...",
              "Yesterday",
              "assets/images/F-ggch2XkAAabnC-1702305549.jpg",
              badge: "3",
            ),
            _buildChannelItem(
              "شباب + ",
              "Important Announcement ",
              "Wednesday",
              "assets/images/photo_5917939320541530828_y.jpg",
              badge: "1",
            ),
            _buildChannelItem(
              "Key of Information Technology|KIT ",
              "Important Announcement ",
              "Wednesday",
              "assets/images/kit.png",
              badge: "1",
            ),

          ],
        ),
      ),
    );
  }

  // Widget Status item
  static Widget _buildStatusItem(String name, String imgPath, {bool isAdd = false}) {
    return Container(
      width: 70,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(imgPath),
              ),
              if (isAdd)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 18),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Widget Channel item
  static Widget _buildChannelItem(
      String name, String message, String time, String imgPath,
      {String? badge}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(imgPath),
        radius: 24,
      ),
      title: Text(
        name,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white70),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: const TextStyle(color: Colors.white54, fontSize: 12)),
          if (badge != null)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge,
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }
}