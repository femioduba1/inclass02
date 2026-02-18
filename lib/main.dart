import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  // STATE MANAGEMENT: Variable to track current theme mode (light, dark, or system)
  ThemeMode _themeMode = ThemeMode.system;

  // THEME TOGGLE METHOD: Updates the theme mode and triggers UI rebuild
  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',
      
      
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        primaryColor: Colors.blue[700],
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ),

      // CUSTOM DARK THEME: Modern dark purple and grey color scheme
      // Reduces eye strain in low-light environments with cohesive colors
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        primaryColor: Colors.deepPurple[300],
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepPurple[700],
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 8,
          color: Colors.grey[850],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
        ),
      ),
      
      themeMode: _themeMode, 

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             
              Card(
                margin: const EdgeInsets.all(20),
                elevation: _themeMode == ThemeMode.dark ? 8 : 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        width: 280,
                        height: 180,
                        decoration: BoxDecoration(
                          color: _themeMode == ThemeMode.dark
                              ? Colors.deepPurple[100]
                              : Colors.blue[50],
                          borderRadius: BorderRadius.circular(16),
                          // Enhanced styling with gradient border effect
                          border: Border.all(
                            color: _themeMode == ThemeMode.dark
                                ? Colors.deepPurple[300]!
                                : Colors.blue[300]!,
                            width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'Mobile App Development Testing',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _themeMode == ThemeMode.dark
                                ? Colors.deepPurple[900]
                                : Colors.blue[900],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Theme control label with proper styling
                      Text(
                        'Choose the Theme:',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      
                      const SizedBox(height: 16),

                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Dynamic icon that changes based on theme
                          Icon(
                            _themeMode == ThemeMode.dark
                                ? Icons.nightlight_round
                                : Icons.wb_sunny,
                            size: 32,
                            color: _themeMode == ThemeMode.dark
                                ? Colors.deepPurple[300]
                                : Colors.orange[700],
                          ),
                          
                          const SizedBox(width: 12),
                          
                          // Switch widget with proper state management
                          Switch(
                            value: _themeMode == ThemeMode.dark,
                            // onChanged callback updates state and rebuilds UI
                            onChanged: (isDark) {
                              setState(() {
                                _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
                              });
                            },
                            activeColor: Colors.deepPurple[300],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 20,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Toggle the switch to change themes',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}