import 'package:flutter/material.dart';

void main() {
  runApp(const ListCycleApp());
}

class ListCycleApp extends StatelessWidget {
  const ListCycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle Example',
      home: const ListCycleScreen(),
    );
  }
}

class ListCycleScreen extends StatefulWidget {
  const ListCycleScreen({super.key});

  @override
  State<ListCycleScreen> createState() => _ListCycleScreenState();
}

class _ListCycleScreenState extends State<ListCycleScreen> {
  final List<String> items = [
    'Lightning Mcqueen',
    'Chick Hicks',
    'Finn McMissile',
    'Strip Weathers',
    'Doc Hudson',
  ];

  //kani mao ni katong e passed ang parameter
  void showSnackBar(BuildContext context, String itemName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You selected $itemName!'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle Example')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          //e pass and showSnackBar function padung sa custom widget
          return ItemCard(
            itemName: items[index],
            onPressed: (name) => showSnackBar(context, name),
          );
        },
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final String itemName;
  final Function(String) onPressed;

  const ItemCard({super.key, required this.itemName, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(itemName),
        trailing: ElevatedButton(
          onPressed: () => onPressed(itemName),
          child: const Text('Select'),
        ),
      ),
    );
  }
}
