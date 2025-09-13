import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Communitypage extends StatelessWidget {
  const Communitypage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // لون الخلفية
      backgroundColor: const Color(0xFF121B22),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        elevation: 0,
        title: const Text(
          'Communities',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.white,),
        ),
        actions: [
          IconButton(
            icon:  Icon(Icons.add, color: Colors.teal),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildCommunitySection(
              context,
              title: 'FUNDEV 6 Community' ,

              items: [
                _buildAnnouncementItem(
                  'New groups “FUNDEV 6 Tasks & Projects” and “Fundev 01/06” added',
                  '28/08/2025',
                ),
                _buildChatItem(
                  'Fundev 01/06',
                  '~ lojuin: 📸 Photo',
                  '11:22 AM',
                  photoUrl: 'assets/images/photo_6030586520190175732_y.jpg',
                ),
              ],
            ),
            _buildCommunitySection(
              context,
              title: 'KIT 2025/2024',
              items: [
                _buildAnnouncementItem(
                  'you removed the group “Photos"',
                  '20/08/2025',
                ),
                _buildChatItem(
                  'Designer & social',
                  'okk: You: ✅',
                  '10:37 AM',
                  icon: Icons.people_outline,
                ),
                _buildChatItem(
                  'KIT chat',
                  'thanks: farah',
                  'Tuesday',
                  icon: Icons.people_outline,
                ),
              ],
            ),
            _buildCommunitySection(
              context,
              title: 'HuBot Community',
              items: [
                _buildAnnouncementItem(
                  '',
                  'Tuesday',
                  isRtl: true,
                ),
                _buildChatItem(
                  'Sumo Robot 2024',
                  '~ Zaid joined from the community',
                  '23/07/2025',
                  icon: FontAwesomeIcons.robot,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
// دالة لبناء قسم مجتمع كامل
  Widget _buildCommunitySection(BuildContext context, {
    required String title,
    required List<Widget> items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, 
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          ...items,
        ],
      ),
    );
  }


  // دالة لبناء عنصر إعلان
  Widget _buildAnnouncementItem(String text, String time, {bool isRtl = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.volume_up,
            color: Colors.teal
            ,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Announcements',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 4),
                // تحديد اتجاه النص
                Directionality(
                  textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                  child: Text(
                    text,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(color: Colors.grey.withOpacity(0.7)),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.star,
            color: Colors.yellow.withOpacity(0.7),
            size: 16,
          ),
        ],
      ),
    );
  }


  Widget _buildChatItem(
      String title,
      String message,
      String time, {
        IconData icon = Icons.people_alt_outlined,
        String? photoUrl,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (photoUrl != null)
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(photoUrl),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF282828),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(color: Colors.grey.withOpacity(0.7)),
          ),
        ],
      ),
    );
  }
}