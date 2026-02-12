import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget{
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("awarcito_pe",style: TextStyle(color: Colors.white),),
        actions: [
          Icon(Icons.notifications_none),
          SizedBox(width: 10),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding:const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(
                      "https://avatars.githubusercontent.com/u/213739833?v=4&size=64",
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [

                      Column(
                        children: [
                          Text("55",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          Text("Posts",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),

                      Column(
                        children: [
                          Text("110K",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          Text("Followers",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),

                    ],
                  ),
                )
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "awar_pe",
              style: TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: const Center(
                      child: Text(
                        "Following",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        "Mensaje",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey,
                  backgroundImage: NetworkImage("https://i.pinimg.com/736x/0a/b2/f3/0ab2f3b1c2a867d2758bf7c6fd51048d.jpg"),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage("https://i.pinimg.com/736x/27/a1/7a/27a17acc2e3833d778b07b46187e45af.jpg"),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey,
                  backgroundImage: NetworkImage(
                    "https://i.pinimg.com/736x/fc/0c/f4/fc0cf416dc10d5459d5a7ace49544660.jpg",
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                    "https://i.pinimg.com/736x/25/e5/5b/25e55b3a5cde571c3a2c7c22d7670b9f.jpg",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: List.generate(9, (index) {
                return Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://i.pinimg.com/736x/32/04/45/3204451014d178d9c139b05beb2872cb.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                );
              }),
            )


          ],
        ),

      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Buscar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Perfil",
          ),
        ],
      ),
    );
  }
}


