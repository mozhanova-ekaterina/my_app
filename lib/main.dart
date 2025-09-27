import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Плавающий горизонтальный список',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1️⃣ Хедер сверху, исчезает при скролле вниз
          SliverToBoxAdapter(
            child: Container(
              height: 80,
              color: Colors.blue,
              alignment: Alignment.center,
              child: const Text(
                'Хедер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 2️⃣ Горизонтальный список, плавающий при скролле вверх
          SliverAppBar(
            floating: true, // появляется при прокрутке вверх
            snap: true,     // мгновенно появляется
            pinned: false,  // не закреплён навсегда
            backgroundColor: Colors.white,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  itemCount: 15,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 100,
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.orange[100 * ((index % 8) + 1)],
                      alignment: Alignment.center,
                      child: Text('Item $index'),
                    );
                  },
                ),
              ),
            ),
          ),

          // 3️⃣ Вертикальный список
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Container(
                  height: 80,
                  margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  color: Colors.teal[100 * ((index % 8) + 1)],
                  alignment: Alignment.center,
                  child: Text(
                    'Вертикальный item $index',
                    style: const TextStyle(fontSize: 18),
                  ),
                );
              },
              childCount: 20,
            ),
          ),
        ],
      ),
    );
  }
}
