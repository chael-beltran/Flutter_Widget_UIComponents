import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GeeksForGeeks"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
          ),
          onPressed: () {
            // MODIFIED: Show custom alert dialog when the button is clicked.
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                // ===== MODIFIED: Adding X icon at top-right =====
                title: Stack(
                  clipBehavior:
                      Clip.none,
                  children: [
                    const Text(
                      "Alert Dialog Box",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ), 
                    Positioned(
                      right: -20,
                      top: -20,
                      child: IconButton(
                        icon: const Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          // MODIFIED: Show confirmation dialog when X is clicked.
                          showDialog(
                            context: context,
                            builder: (confirmCtx) => AlertDialog(
                              title: const Text("Are you sure?"),
                              content: const Text(
                                "Do you really want to close this dialog?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(confirmCtx).pop();
                                  },
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(confirmCtx).pop();
                                    Navigator.of(ctx).pop();
                                  },
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                content: const Text("You have raised an Alert Dialog Box"),
                // ===== MODIFIED ACTIONS: Adding a Yes/No choices and centered it.=====
                actionsAlignment:
                    MainAxisAlignment.center, // MODIFIED: Center actions.
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("You chose YES")),
                      ); // ADDED: Adding a feedback when Yes is clicked.
                    },
                    child: const Text("Yes"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("You chose NO")),
                      ); // ADDED: Adding a feedback when No is clicked.
                    },
                    child: const Text("No"),
                  ),
                ],
              ),
            );
          },
          child: const Text("Show alert Dialog box"),
        ),
      ),
    );
  }
}
