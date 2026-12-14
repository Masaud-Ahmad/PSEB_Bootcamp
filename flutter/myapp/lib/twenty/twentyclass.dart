import 'package:flutter/material.dart';

class WatsapUI extends StatelessWidget {
  const WatsapUI({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Ali Khan',
        'message': 'Hey! How are you?',
        'time': '10:45 AM',
        'image': 'https://i.pravatar.cc/150?img=12',
        'unread': 2,
      },
      {
        'name': 'Sara Ahmed',
        'message': 'See you tomorrow!',
        'time': '09:30 AM',
        'image': 'https://i.pravatar.cc/150?img=47',
        'unread': 1,
      },
      {
        'name': 'Usman',
        'message': 'Flutter class was great!',
        'time': 'Yesterday',
        'image': 'https://i.pravatar.cc/150?img=11',
        'unread': 3,
      },
      {
        'name': 'Ayesha',
        'message': 'Send me the assignment.',
        'time': 'Yesterday',
        'image': 'https://i.pravatar.cc/150?img=44',
        'unread': 0,
      },
      {
        'name': 'Hamza',
        'message': 'Okay, thank you!',
        'time': 'Monday',
        'image': 'https://i.pravatar.cc/150?img=13',
        'unread': 5,
      },
      {
        'name': 'Fatima',
        'message': 'Where are you?',
        'time': 'Monday',
        'image': 'https://i.pravatar.cc/150?img=45',
        'unread': 1,
      },
      {
        'name': 'Ahmed Raza',
        'message': 'Check your WhatsApp.',
        'time': 'Sunday',
        'image': 'https://i.pravatar.cc/150?img=15',
        'unread': 0,
      },
    ];
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text(
            'Whatsapp',
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.message, color: Colors.white)),
              Tab(icon: Icon(Icons.update, color: Colors.white)),
              Tab(icon: Icon(Icons.call, color: Colors.white)),
            ],
          ),
        ),

        body: ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(chats[index]['image']),
              ),
              title: Text(chats[index]['name']),
              subtitle: Text(chats[index]['message']),
              trailing: chats[index]['unread'] != 0
                  ? Column(
                      children: [
                        Text(chats[index]['time']),
                        SizedBox(height: 10),
                        Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green,
                          ),
                          child: Center(
                            child: Text(
                              chats[index]['unread'].toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Text(chats[index]['time']),
            );
          },
        ),
      ),
    );
  }
}



//int age = 19;

//if(age> 19){}else{}


// age>19 ? print(adult) : print(child);