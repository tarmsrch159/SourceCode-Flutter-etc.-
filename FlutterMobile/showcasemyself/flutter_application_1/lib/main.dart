import 'package:flutter/material.dart';
import 'package:app_tutorial/app_tutorial.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Tutorial Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'App Tutorial Demo'),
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

  List<TutorialItem> items = [];

  final incrementKey = GlobalKey();
  final avatarKey = GlobalKey();
  // final textKey = GlobalKey();

  TutorialCoachMark? tutorialCoachMark;
  List<TargetFocus> targets = [];

  GlobalKey profileKey = GlobalKey();
  GlobalKey textKey = GlobalKey();
  GlobalKey searchKey = GlobalKey();
  GlobalKey popularKey = GlobalKey();
  GlobalKey specialKey = GlobalKey();

  void _showTutorialCoachmark() {
    _initTarget();
    tutorialCoachMark = TutorialCoachMark(
      targets: targets,
    )..show(context: context);
  }

  void _initTarget() {
    targets = [
      TargetFocus(identify: 'profile-key', keyTarget: profileKey, contents: [
        TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) {
              return CoachmarkDesc(
                text: 'test coach mark',
                skip: 'test skip',
                next: 'test next',
                onNext: () {
                  controller.next();
                },
                onSkip: () {
                  controller.skip();
                },
              );
            })
      ]),
      TargetFocus(identify: 'text-key', keyTarget: textKey, contents: [
        TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) {
              return CoachmarkDesc(
                text: 'test coach mark',
                skip: 'test skip',
                next: 'test next',
                onNext: () {
                  controller.next();
                },
                onSkip: () {},
              );
            })
      ]),
    ];
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void initItems() {
    items.addAll({
      TutorialItem(
        globalKey: incrementKey,
        color: Colors.black.withOpacity(0.6),
        borderRadius: const Radius.circular(15.0),
        shapeFocus: ShapeFocus.roundedSquare,
        child: const TutorialItemContent(
          arrowDirection: TutorialArrowDirection.top,
          title: 'Increment button',
          content: 'This is the increment button',
        ),
      ),
      TutorialItem(
        globalKey: textKey,
        shapeFocus: ShapeFocus.square,
        borderRadius: const Radius.circular(15.0),
        child: const TutorialItemContent(
          arrowDirection: TutorialArrowDirection.top,
          title: 'Counter text',
          content: 'This is the text that displays the status of the counter',
        ),
      ),
      TutorialItem(
        globalKey: avatarKey,
        color: Colors.black.withOpacity(0.6),
        shapeFocus: ShapeFocus.oval,
        child: const TutorialItemContent(
          arrowDirection: TutorialArrowDirection.top,
          title: 'Avatar',
          content: 'This is the avatar that displays something',
        ),
      ),
    });
  }

  @override
  void initState() {
    // initItems();
    // _initTarget();
    // Future.delayed(const Duration(microseconds: 200)).then((value) {
    //   Tutorial.showTutorial(context, items, onTutorialComplete: () {
    //     // Code to be executed after the tutorial ends
    //     print('Tutorial is complete!');
    //   });
    // });
    Future.delayed(const Duration(microseconds: 200)).then((value) {
      // _showTutorialCoachmark();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        leading: Icon(
          Icons.add_circle_outline_rounded,
          key: avatarKey,
        ),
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
      floatingActionButton: FloatingActionButton(
        key: profileKey,
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TutorialItemContent extends StatelessWidget {
  const TutorialItemContent({
    super.key,
    required this.title,
    required this.content,
    required this.arrowDirection, // Add this parameter
  });

  final String title;
  final String content;
  final TutorialArrowDirection arrowDirection; // Add this enum

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Stack(
      // Use a Stack to position the arrow
      children: [
        Center(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.1),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Column(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(color: Colors.black),
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      content,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () => Tutorial.skipAll(context),
                          child: const Text(
                            'Skip onboarding',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        const TextButton(
                          onPressed: null,
                          child: Text(
                            'Next',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          // Position the arrow
          top: arrowDirection == TutorialArrowDirection.top ? 0 : null,
          bottom: arrowDirection == TutorialArrowDirection.bottom ? 0 : null,
          left: arrowDirection == TutorialArrowDirection.left ? 0 : null,
          right: arrowDirection == TutorialArrowDirection.right ? 0 : null,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.arrow_downward, // Change the icon based on the direction
                color: Colors.black,
                size: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

enum TutorialArrowDirection { top, bottom, left, right } // Add this enum

class CoachmarkDesc extends StatefulWidget {
  const CoachmarkDesc({
    super.key,
    required this.text,
    this.skip = "Skip",
    this.next = "Next",
    this.onSkip,
    this.onNext,
  });
  final String text;
  final String skip;
  final String next;
  final void Function()? onSkip;
  final void Function()? onNext;
  @override
  State<CoachmarkDesc> createState() => _CoachmarkDescState();
}

class _CoachmarkDescState extends State<CoachmarkDesc> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.text),
          Row(
            children: [
              ElevatedButton(
                  onPressed: widget.onSkip, child: Text(widget.skip)),
              ElevatedButton(
                  onPressed: widget.onNext, child: Text(widget.next)),
            ],
          )
        ],
      ),
    );
  }
}
