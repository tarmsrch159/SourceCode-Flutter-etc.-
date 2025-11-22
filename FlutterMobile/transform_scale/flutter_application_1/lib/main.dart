import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
    // return ScaleTransition(
    //   scale: _scaleController,
    //   child: Stack(
    //     children: [
    //       MaterialApp(
    //         title: 'Flutter Demo',
    //         theme: ThemeData(
    //           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    //           useMaterial3: true,
    //         ),
    //         home: const MyHomePage(title: 'Flutter Demo Home Page'),
    //       ),
    //       Positioned(
    //         bottom: 16,
    //         left: 16,
    //         child: FloatingActionButton(
    //           onPressed: _handleTap,
    //           child: Icon(Icons.zoom_in),
    //           mini: true,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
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

  TransformationController _controller = TransformationController();
  double _initialScale = 0.7; // ค่าเริ่มต้นสำหรับซูมออก
  double _contentWidth = 300; // กำหนดขนาดคอนเทนต์
  double _contentHeight = 300;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // คำนวณขนาดหน้าจอ
      Size screenSize = MediaQuery.of(context).size;

      // คำนวณการแปลให้คอนเทนต์อยู่ตรงกลาง
      double xTranslate =
          (screenSize.width - (_contentWidth * _initialScale)) / 2;
      double yTranslate =
          (screenSize.height - (_contentHeight * _initialScale)) / 2;

      _controller.value = Matrix4.identity()
        ..scale(_initialScale)
        ..translate(xTranslate / _initialScale, yTranslate / _initialScale);

      setState(() {}); // อัปเดตหน้าจอหลังจากคำนวณการแปล
    });
  }

  void _zoomIn() {
    setState(() {
      _controller.value = Matrix4.identity()
        ..scale(_controller.value.getMaxScaleOnAxis() * 1.2);
    });
  }

  void _zoomOut() {
    setState(() {
      _controller.value = Matrix4.identity()
        ..scale(_controller.value.getMaxScaleOnAxis() / 1.2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Scaffold(
        body: InteractiveViewer(
          transformationController: _controller,
          minScale: 0.5,
          maxScale: 4.0,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).colorScheme.inversePrimary,
              title: Text(widget.title),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text(
                    'You have pushed the button this many times:',
                  ),
                  Text(
                    '$_counter',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
            floatingActionButton: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  onPressed: _zoomIn,
                  child: Icon(Icons.zoom_in),
                ),
                SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: _zoomOut,
                  child: Icon(Icons.zoom_out),
                ),
              ],
            ), // This trailing comma makes auto-formatting nicer for build methods.
          ),
        ),
      ),
    );
  }
}
