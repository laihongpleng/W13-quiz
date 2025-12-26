import 'package:flutter/material.dart';
import '../../data/mock_grocery_repository.dart';
import '../../models/grocery.dart';
import 'grocery_form.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  int _currentIndex = 0;
  void onCreate() async {
    // Navigate to the form screen using the Navigator push
    Grocery? newGrocery = await Navigator.push<Grocery>(
      context,
      MaterialPageRoute(builder: (context) => const GroceryForm()),
    );
    if (newGrocery != null) {
      setState(() {
        dummyGroceryItems.add(newGrocery);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
      body: _currentIndex == 0 ? ListAllGrocery() : SearchGrocery(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_grocery_store),
            label: 'Grocery',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        ],
      ),
    );
  }
}

class ListAllGrocery extends StatelessWidget {
  const ListAllGrocery({super.key});

  @override
  Widget build(BuildContext context) {
    if (dummyGroceryItems.isEmpty) {}
    return ListView.builder(
      itemCount: dummyGroceryItems.length,
      itemBuilder: (context, index) {
        return GroceryTile(grocery: dummyGroceryItems[index]);
      },
    );
  }
}

class SearchGrocery extends StatefulWidget {
  const SearchGrocery({super.key});

  @override
  State<SearchGrocery> createState() => _SearchGroceryState();
}

class _SearchGroceryState extends State<SearchGrocery> {
  String input = '';

  @override
  Widget build(BuildContext context) {
    final filteredItems = dummyGroceryItems.where((item) {
      return item.name.toLowerCase().contains(input.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Search Grocery',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                input = value;
              });
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              return GroceryTile(grocery: filteredItems[index]);
            },
          ),
        ),
      ],
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 15, height: 15, color: grocery.category.color),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
