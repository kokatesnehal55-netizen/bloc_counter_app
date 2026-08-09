import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/counter_state.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => CounterBloc(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Tracker',
      theme: ThemeData(
      useMaterial3: true,

      scaffoldBackgroundColor: Color.fromARGB(255, 179, 229, 239),

       appBarTheme: const AppBarTheme(
       backgroundColor: Color.fromARGB(255, 117, 231, 244),
       foregroundColor: Colors.white,
       elevation: 4,
      ),
    ),
      home: const StudyTrackerScreen(),
    );
  }
}

class StudyTrackerScreen extends StatelessWidget {
  const StudyTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '📚 Study Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: BlocConsumer<CounterBloc, CounterState>(
        listener: (context, state) {
          if (state.isReset) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🔄 Today\'s progress has been reset!'),
              ),
            );
          }
        },

        builder: (context, state) {
          double progress = state.counter / 10;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const Text(
                    'Today\'s Study Progress',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Complete 10 study sessions today 🎯',
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Counter Card
                  Card(
                    elevation: 6,
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        children: [

                          const Text(
                            'Study Sessions',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            '${state.counter}/10',
                            style: const TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Progress Bar
                  LinearProgressIndicator(
                   value: progress,
                   minHeight: 12,
                   borderRadius: BorderRadius.circular(10),

                   backgroundColor: const Color.fromARGB(179, 243, 244, 244),
                   color: const Color.fromARGB(255, 13, 32, 32),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${(progress * 100).toInt()}% Completed',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      ElevatedButton(
                        onPressed: state.counter > 0
                            ? () {
                                context
                                    .read<CounterBloc>()
                                    .add(Decrement());
                              }
                            : null,
                        child: const Text('➖'),
                      ),

                      const SizedBox(width: 15),

                      ElevatedButton(
                        onPressed: () {
                          context
                              .read<CounterBloc>()
                              .add(Reset());
                        },
                        child: const Text('🔄 Reset'),
                      ),

                      const SizedBox(width: 15),

                      ElevatedButton(
                        onPressed: state.counter < 10
                            ? () {
                                context
                                    .read<CounterBloc>()
                                    .add(Increment());
                              }
                            : null,
                        child: const Text('➕'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  if (state.counter == 10)
                    const Text(
                      '🎉 Daily Goal Completed!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  else
                    const Text(
                      '💪 Keep studying!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}