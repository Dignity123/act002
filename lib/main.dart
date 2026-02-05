import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 4,
        child: TabsDemo(),
      ),
    );
  }
}

class TabsDemo extends StatefulWidget {
  @override
  _TabsDemoState createState() => _TabsDemoState();
}

class _TabsDemoState extends State<TabsDemo>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: tabs.map((t) => Tab(text: t)).toList(),
        ),
      ),

      // ✅ TASK 3: Bottom App Bar
      bottomNavigationBar: BottomAppBar(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.home),
              Icon(Icons.search),
              Icon(Icons.settings),
            ],
          ),
        ),
      ),

      // ✅ TASK 4: Customized Tabs
      body: TabBarView(
        controller: _tabController,
        children: [

          // 🔵 TAB 1 — Text + Alert Dialog
          Container(
            color: Colors.blue[100],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to Tab 1',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text('Alert'),
                          content: Text('This is an Alert Dialog'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context),
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Show Alert'),
                  ),
                ],
              ),
            ),
          ),

          // 🟢 TAB 2 — Image + Text Inputs
          Container(
            color: Colors.green[100],
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Image.network(
                  'https://www.vhv.rs/dpng/d/460-4609901_georgia-state-university-logo-png-transparent-png.png',
                  width: 150,
                  height: 150,
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Enter Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Enter Email',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),

          // 🟠 TAB 3 — Button + Snackbar
          Container(
            color: Colors.orange[100],
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Button pressed in ${tabs[2]} tab!',
                      ),
                    ),
                  );
                },
                child: Text('Click me'),
              ),
            ),
          ),

          // 🔴 TAB 4 — ListView + Card Widgets
          Container(
            color: Colors.red[100],
            child: ListView(
              padding: EdgeInsets.all(10),
              children: [
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text('Item 1'),
                    subtitle: Text('Details about Item 1'),
                  ),
                ),
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text('Item 2'),
                    subtitle: Text('Details about Item 2'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
