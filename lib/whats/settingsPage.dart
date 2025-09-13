import 'package:flutter/material.dart';

class Settingspage extends StatefulWidget {
  const Settingspage({super.key});

  @override
  State<Settingspage> createState() => _SettingspageState();
}

class _SettingspageState extends State<Settingspage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B22),
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1F2C34),
      ),
      body: ListView(
        children: [

          Container(
            padding: const EdgeInsets.all(8),
            color: const Color(0xFF121B22),
            child: const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: " Search",
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Color(0xFF1F2C34),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

           SizedBox(height: 16),


          _buildProfileSection(),

          const SizedBox(height: 16),


          _buildListSection(
            items: [
              _buildListItem(icon: Icons.list, title: 'Lists'),
              _buildListItem(icon: Icons.campaign, title: 'Broadcast messages'),
              _buildListItem(icon: Icons.star, title: 'Starred'),
              _buildListItem(icon: Icons.devices, title: 'Linked devices'),
            ],
          ),

          const SizedBox(height: 16),


          _buildListSection(
            items: [
              _buildListItem(icon: Icons.account_circle, title: 'Account'),
              _buildListItem(icon: Icons.lock, title: 'Privacy'),
              _buildListItem(icon: Icons.chat_bubble, title: 'Chats'),
              _buildListItem(icon: Icons.notifications, title: 'Notifications'),
              _buildListItem(icon: Icons.download, title: 'Storage and data'),
            ],
          ),
           SizedBox(height: 16),


          _buildListSection(
            items: [
              _buildListItem(icon: Icons.help , title: 'Help'),
              _buildListItem(icon: Icons.add_circle_outline, title: 'Invite a frind'),

            ],
          ),
          SizedBox(height: 16),


        ],

      ),


    );
  }
}

Widget _buildProfileSection() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16.0),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    decoration: BoxDecoration(
      color: const Color(0xFF1F2C34),
      borderRadius: BorderRadius.circular(10.0),
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage("assets/images/Untitled design (17).png"),
        ),
         SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
              Text(
                'جنى',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4.0),
              Text(
                'واجعلني خيرا لنفسي ولمن حولي يا الله.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14.0,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.qr_code_2_rounded, color: Colors.white),
        ),
      ],
    ),
  );
}


Widget _buildListSection({required List<Widget> items}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16.0),
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    decoration: BoxDecoration(
      color: const Color(0xFF1F2C34),
      borderRadius: BorderRadius.circular(10.0),
    ),
    child: Column(
      children: items,
    ),
  );
}


Widget _buildListItem({required IconData icon, required String title}) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
    leading: Icon(icon, color: Colors.white70),
    title: Text(
      title,
      style: const TextStyle(color: Colors.white),
    ),
    trailing: const Icon(Icons.chevron_right, color: Colors.white54),
    onTap: () {

    },
  );
}