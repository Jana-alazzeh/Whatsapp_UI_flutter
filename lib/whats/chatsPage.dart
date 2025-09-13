import 'package:flutter/material.dart';
import 'package:whatsapp/whats/users.dart';

class Chatspage extends StatefulWidget {
  const Chatspage({super.key});

  @override
  State<Chatspage> createState() => _ChatspageState();
}

class _ChatspageState extends State<Chatspage> {
  List<Users> users = [
    Users(id: 1, name: "Jana (you)", imageURL: "assets/images/Untitled design (17).png", lastMessage: "ui/ux course", time: "10:30 AM", unreadCount: 0),
    Users(id: 2, name: "Mametoo❤️", imageURL: "assets/images/photo_5852640523263789477_w.jpg", lastMessage: "Where are you?.", time: "9:15 AM", unreadCount: 2),
    Users(id: 3, name: "Heba💖", imageURL: "assets/images/photo_5917939320541530824_y.jpg", lastMessage: "I’m studying now.", time: "Yesterday", unreadCount: 1),
    Users(id: 4, name: "Bisan💕", imageURL: "assets/images/photo_5879470415162755448_x.jpg", lastMessage: "Miss you ❤️", time: "Sunday", unreadCount: 3),
    Users(id: 5, name: "Lojain💗", imageURL: "assets/images/photo_5917939320541530825_y.jpg", lastMessage: "Good night!", time: "11:45 PM", unreadCount: 0),
    Users(id: 6, name: "sadeen💕", imageURL: "assets/images/photo_5917939320541530826_y.jpg", lastMessage: "See you soon.", time: "08:00 AM", unreadCount: 4),
    Users(id: 7, name: "Sara💗", imageURL: "assets/images/photo_5917939320541530827_y.jpg", lastMessage: "Don’t forget our project.", time: "Monday", unreadCount: 1),
    Users(id: 8, name: "Tabark💖", imageURL: "assets/images/photo_5917939320541530828_y.jpg", lastMessage: "I will call you later.", time: "Yesterday", unreadCount: 0),
    Users(id: 9, name: "Dina💕", imageURL: "assets/images/photo_5917939320541530829_y.jpg", lastMessage: "Thank you so much!", time: "07:20 PM", unreadCount: 2),
    Users(id: 10, name: "Aryam💖", imageURL: "assets/images/photo_5917939320541530831_y.jpg", lastMessage: "Can you help me?", time: "Friday", unreadCount: 0),
    Users(id: 11, name: "Haneen💗", imageURL: "assets/images/photo_5917939320541530832_y.jpg", lastMessage: "Good luck!", time: "Yesterday", unreadCount: 5),
    Users(id: 12, name: "Aya💕", imageURL: "assets/images/photo_5917939320541530833_y.jpg", lastMessage: "I am on my way.", time: "02:10 PM", unreadCount: 0),
    Users(id: 13, name: "Hadeel💖", imageURL: "assets/images/photo_5917939320541530834_y.jpg", lastMessage: "Lets meet tomorrow!", time: "Today", unreadCount: 1),
    Users(id: 14, name: "Layan ", imageURL: "assets/images/photo_5917939320541530835_y.jpg", lastMessage: "Call me please.", time: "Wednesday", unreadCount: 0),
    Users(id: 15, name: "Tala ZU", imageURL: "assets/images/photo_5917939320541530836_y.jpg", lastMessage: "See you at class.", time: "Yesterday", unreadCount: 2),
    Users(id: 16, name: "Joud", imageURL: "assets/images/photo_5917939320541530837_y.jpg", lastMessage: "Happy birthday! 🎉", time: "Saturday", unreadCount: 0),
    Users(id: 17, name: "Lama", imageURL: "assets/images/photo_5917939320541530838_y.jpg", lastMessage: "Check your email.", time: "05:50 PM", unreadCount: 3),
    Users(id: 18, name: "Farah💖", imageURL: "assets/images/photo_5917939320541530839_y.jpg", lastMessage: "I’m at the cafe.", time: "Today", unreadCount: 0),
    Users(id: 19, name: "Mais💗", imageURL: "assets/images/photo_5931539905714963233_x.jpg", lastMessage: "Don’t be late.", time: "Yesterday", unreadCount: 1),
    Users(id: 20, name: "Rand ", imageURL: "assets/images/photo_6030586520190175732_y.jpg", lastMessage: "Good morning 🌸", time: "08:45 AM", unreadCount: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121B22), // خلفية دارك
      appBar: AppBar(
        title: Text(
          "Chats",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF1F2C34),
      ),
      body: Column(
        children: [

          Container(
            padding: EdgeInsets.all(8),
            color: Color(0xFF121B22),
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Ask MetaAI Or Search",
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Color(0xFF1F2C34),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.separated(
              itemCount: users.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: Colors.grey[800],
              ),
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(user.imageURL ?? ''),
                    radius: 25,
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        user.name ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        user.time ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    user.lastMessage ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                  trailing: (user.unreadCount != null && user.unreadCount! > 0)
                      ? Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${user.unreadCount}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  )
                      : null,
                  onTap: () {

                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
