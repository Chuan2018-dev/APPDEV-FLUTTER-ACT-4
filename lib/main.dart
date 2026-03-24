import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dart variables
    String appTitle = 'Basic Information App';
    String studentName = 'Christian Trimucha';
    String program = 'BSIT';
    int yearLevel = 3;

    return MaterialApp( // MaterialApp
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: Scaffold( // Scaffold
        appBar: AppBar(
          title: Text(appTitle), // Text
          centerTitle: true,
        ),
        body: Center( // 1. Center
          child: Padding( // 2. Padding
            padding: const EdgeInsets.all(20.0),
            child: Column( // 3. Column
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container( // 4. Container
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueAccent),
                  ),
                  child: Column( // another Column
                    children: [
                      const Text( // 5. Text
                        'Student Information',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20), // 6. SizedBox

                      Row( // 7. Row
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Name: ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            studentName,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12), // SizedBox

                      Row( // Row
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Program: ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            program,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12), // SizedBox

                      Row( // Row
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Year Level: ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '$yearLevel',
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}