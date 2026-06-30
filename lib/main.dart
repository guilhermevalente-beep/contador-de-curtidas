import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Curtidas',
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: Color(0xFFFCDD3D),
          onPrimary: Color(0xFF0F2042),
          secondary: Color(0xFF439A6B),
          onSecondary: Colors.white,
          surface: Color(0xFF14244D),
          onSurface: Color(0xFFE2EAF4),
          error: Colors.red,
          onError: Colors.white,
        ),

        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFE2EAF4), fontSize: 16),
          headlineMedium: TextStyle(
            color: Color(0xFFFCDD3D),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const MyHomePage(title: 'Contador de curtidas'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    String mensagem = 
        _counter == 0? 'Ninguém curtiu ainda...🥲' 
        : _counter >= 10? 'Meta Atingida!​​🥳​'
        : 'Obrigado por curtir!🤩';

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 300,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 4,
                ),
              ),
              child: Image.asset( 
                _counter >= 10? 'assets/images/image2.jpeg'
                :'assets/images/image.jpeg',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 30),
            Text(mensagem, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 10),
            Text(
              'Quantidade de curtidas:',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                TextButton.icon(
                  onPressed:() => setState(() => _counter = 0),
                  icon: const Icon(Icons.refresh),
                  label: const Text ('Zerar')
                  ),
                  const SizedBox(width: 20),
                TextButton.icon(
                  onPressed:() => _counter > 0? setState(() => _counter--): null,
                  icon: const Icon(Icons.heart_broken),
                  label: const Text ('Retirar')
                  ),

              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        child: const Icon(Icons.favorite),
      ),
    );
  }
}
