import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:simple_todo/core/constants/app_colors.dart';
import 'package:simple_todo/shared/widgets/button/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: ListTile(
            title: Text("Halo!!!!!"),
            subtitle: Text("Ferdinand Felix"),
            leading: CircleAvatar(backgroundColor: AppColors.primary),
            trailing: Icon(Icons.notifications),
          ),
        ),
        body: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            spacing: 10,
            children: [
              herocard(),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "In Progress",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
                  ),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        ProgressCard(
                          color: const Color.fromARGB(255, 200, 238, 255),
                        ),
                        ProgressCard(
                          color: const Color.fromARGB(255, 255, 214, 228),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: ConvexAppBar(
          style: TabStyle.fixedCircle,
          backgroundColor: AppColors.accent,
          color: AppColors.primary,
          items: [
            TabItem(icon: Icons.home, title: ""),
            TabItem(icon: Icons.calendar_month, title: ""),
            TabItem(icon: Icons.add, title: ""),
            TabItem(icon: Icons.book, title: ""),
            TabItem(icon: Icons.people, title: ""),
          ],
        ),
      ),
    );
  }

  Card herocard() {
    return Card(
      color: AppColors.primary,
      child: ListTile(
        title: Row(
          children: [
            Expanded(
              flex: 7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your today's task almost done!",
                    style: TextStyle(color: AppColors.accent, fontSize: 13),
                  ),
                  AppButton(text: "View Task"),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: AspectRatio(
                aspectRatio: 1,
                child: CircularProgressIndicator(
                  value: 0.7,
                  color: AppColors.accent,
                  backgroundColor: Colors.grey,
                ),
              ),
            ),
          ],
        ),
        trailing: Icon(Icons.more_horiz, color: AppColors.accent),
      ),
    );
  }
}

class ProgressCard extends StatelessWidget {
  final Color color;
  const ProgressCard({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Card(
        color: color,
        child: ListTile(
          title: Text("Office Project", style: TextStyle(fontSize: 11)),

          subtitle: Text(
            "Grocery shopping app design",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
          ),
        ),
      ),
    );
  }
}
