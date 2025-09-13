import 'package:flutter/material.dart';
import 'callsModel.dart';

class Callspage extends StatefulWidget {
  Callspage({super.key});

  final List<Call> calls = [
    Call(name: "Mametoo❤️", image: "assets/images/photo_5852640523263789477_w.jpg", type: "Missed", date: "Wednesday"),
    Call(name: "Tala ZU", image: "assets/images/photo_5917939320541530836_y.jpg", type: "Outgoing", date: "Saturday"),
    Call(name: "Tabark💖", image: "assets/images/photo_5917939320541530828_y.jpg", type: "Missed", date: "Saturday"),
    Call(name: "Bisan💕", image: "assets/images/photo_5879470415162755448_x.jpg", type: "Outgoing", date: "27/08/2025"),
    Call(name: "Mametoo❤️", image: "assets/images/photo_5852640523263789477_w.jpg", type: "Missed", date: "20/08/2025"),
    Call(name: "Haneen💗", image: "assets/images/photo_5917939320541530832_y.jpg", type: "Missed", date: "30/07/2025"),
    Call(name: "Heba💖", image: "assets/images/photo_5917939320541530824_y.jpg", type: "Outgoing", date: "29/07/2025"),
    Call(name: "sadeen💕", image: "assets/images/photo_5917939320541530826_y.jpg", type: "Missed", date: "25/07/2025"),
    Call(name: "Mametoo❤️", image: "assets/images/photo_5852640523263789477_w.jpg", type: "Missed", date: "11/07/2025"),
    Call(name: "Mametoo❤️", image: "assets/images/photo_5852640523263789477_w.jpg", type: "Missed", date: "10/07/2025"),

  ];

  @override
  State<Callspage> createState() => _CallspageState();
}

class _CallspageState extends State<Callspage> {
  TextEditingController searchController = TextEditingController();
  List<Call> displayedCalls = [];

  @override
  void initState() {
    super.initState();
    displayedCalls = widget.calls;
  }

  void filterCalls(String query) {
    final filtered = widget.calls.where((call) {
      final nameLower = call.name!.toLowerCase();
      final queryLower = query.toLowerCase();
      return nameLower.contains(queryLower);
    }).toList();

    setState(() {
      displayedCalls = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121B22),
      appBar: AppBar(
        title: Text(
          "Calls",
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
              controller: searchController,
              onChanged: filterCalls,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: " Search",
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

    Container(
    alignment: Alignment.centerLeft,
    child: Text(
    "   Recent",
    style: TextStyle(
    color: Colors.white,
    fontSize: 18,
    fontWeight: FontWeight.bold,
    ),
    ),
    ),


            Expanded(
            child: ListView.builder(
              itemCount: displayedCalls.length,
              itemBuilder: (context, index) {
                final call = displayedCalls[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(call.image!),
                    radius: 22,
                  ),
                  title: Text(
                    call.name!,
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  subtitle: Row(
                    children: [
                      Icon(
                        call.type == "Missed" ? Icons.call_missed : Icons.call_made,
                        size: 18,
                        color: call.type == "Missed" ? Colors.red : Colors.green,
                      ),
                      SizedBox(width: 4),
                      Text(call.type!, style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  trailing: Text(call.date!, style: TextStyle(color: Colors.grey)),
                  onTap: () {},
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add_call),
      ),
    );
  }
}