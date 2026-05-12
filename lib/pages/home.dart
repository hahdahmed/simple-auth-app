import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:welcome_pro/provider/counter_provider.dart';
import 'package:welcome_pro/provider/theme_provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final counterProvider = Provider.of<CounterProvider>(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        onPressed: () {
          counterProvider.increament();
        },
        child: const Icon(Icons.add),
      ),
      // backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          children: [
            Text("welcome${context.watch<CounterProvider>().counter}"),
            SizedBox(height: 20),

            Row(
              children: [
                Switch(
                  value: context.watch<ThemeProvider>().isDark,
                  onChanged: (value) {
                    context.read<ThemeProvider>().changeTheme(value);
                  },
                ),
                const Text("Dark"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
