import 'package:flutter/material.dart';

class BasicLoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email Field
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16),

            // Password Field
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
            SizedBox(height: 24),

            // Login Button
            ElevatedButton(
              onPressed: () {
                // Add login logic here
                print('Email: ${emailController.text}');
                print('Password: ${passwordController.text}');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Login'),
            ),

            SizedBox(height: 16),

            // Forgot Password
            TextButton(
              onPressed: () {
                // Navigate to forgot password screen
              },
              child: Text('Forgot Password?'),
            ),

            // Sign Up Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    // Navigate to sign up screen
                  },
                  child: Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}




// HELLO WORLD MAIN>DART
/*import 'package:flutter/material.dart';
import 'loginUI.dart';

void main() {
  runApp(const HelloWorldWebApp());
}

class HelloWorldWebApp extends StatelessWidget {
  const HelloWorldWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Web Hello World',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HelloWorldPage(),
    );
  }
}

class HelloWorldPage extends StatelessWidget {
  const HelloWorldPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Web Demo'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh action
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Hello World
            TweenAnimationBuilder(
              duration: const Duration(seconds: 2),
              tween: Tween<double>(begin: 0, end: 1),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(scale: value, child: child),
                );
              },
              child: const Text(
                'Hello World!',
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                  letterSpacing: 2,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Flutter Web Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[400]!, Colors.purple[400]!],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.web, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Flutter Web',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Instructions
            Container(
              width: 500,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Column(
                children: [
                  Icon(Icons.lightbulb, size: 40, color: Colors.amber),
                  SizedBox(height: 10),
                  Text(
                    'This is a Flutter app running in your browser!\n'
                    'No mobile device required.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Try resizing the browser window - Flutter Web is responsive!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Go to Login Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BasicLoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text(
                'Go to Login',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            // Responsive Test
            ResponsiveWidget(
              largeScreen: Container(
                padding: const EdgeInsets.all(15),
                color: Colors.green[100],
                child: const Text(
                  'Large Screen (Desktop)',
                  style: TextStyle(fontSize: 20, color: Colors.green),
                ),
              ),
              mediumScreen: Container(
                padding: const EdgeInsets.all(15),
                color: Colors.blue[100],
                child: const Text(
                  'Medium Screen (Tablet)',
                  style: TextStyle(fontSize: 20, color: Colors.blue),
                ),
              ),
              smallScreen: Container(
                padding: const EdgeInsets.all(15),
                color: Colors.orange[100],
                child: const Text(
                  'Small Screen (Mobile)',
                  style: TextStyle(fontSize: 20, color: Colors.orange),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Show dialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Browser Detected'),
              content: const Text(
                'This Flutter app is running in your web browser!',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
        icon: const Icon(Icons.explore),
        label: const Text('Explore'),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }
}

// Responsive widget for different screen sizes
class ResponsiveWidget extends StatelessWidget {
  final Widget largeScreen;
  final Widget mediumScreen;
  final Widget smallScreen;

  const ResponsiveWidget({
    super.key,
    required this.largeScreen,
    required this.mediumScreen,
    required this.smallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1200) {
          return largeScreen;
        } else if (constraints.maxWidth > 800) {
          return mediumScreen;
        } else {
          return smallScreen;
        }
      },
    );
  }
}
*/