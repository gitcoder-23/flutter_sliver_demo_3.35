import 'package:flutter/material.dart';

class Sliverhome extends StatelessWidget {
  const Sliverhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            backgroundColor: Colors.black,
            pinned: true,
            toolbarHeight: 50,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                'https://images.unsplash.com/photo-1756965812897-3f4c2a6c242c?q=80&w=512&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                fit: BoxFit.cover,
              ),
              title: Text(
                'Sliver App Bar',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          SliverFillRemaining(
            child: Center(
              child: Text(
                'Hello, this is the body of the Sliver App Bar',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          SliverFadeTransition(
            opacity: AlwaysStoppedAnimation(1.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return ListTile(
                  leading: Icon(Icons.star),
                  title: Text('Item #$index'),
                );
              }, childCount: 20),
            ),
          ),
        ],
      ),
    );
  }
}
