import 'package:edu_ws2022_niek_am/components/custom_waves.dart';
import 'package:edu_ws2022_niek_am/pages/history_page.dart';
import 'package:edu_ws2022_niek_am/pages/news_page.dart';
import 'package:edu_ws2022_niek_am/pages/results_page.dart';
import 'package:edu_ws2022_niek_am/utils/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final ValueNotifier<String> theme = ValueNotifier("light");

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: theme,
      builder: (context, value, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final isDarkMode = value == "dark";
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.light,
              statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.dark,
            ),
          );
        });
        
        return MaterialApp(
          theme: value == "light" ? AppTheme.lightTheme : AppTheme.darkTheme,
          home: MainScreen(theme: theme),
        );
      }
    );
  }
}

class MainScreen extends StatelessWidget {
  final ValueNotifier<String> theme;
  
  const MainScreen({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () => changeTheme(context), 
            icon: Icon(Icons.settings, color: Colors.white,)
          )
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column( 
          children: [
            Container(
              padding: EdgeInsets.only(top: 70),
              decoration: AppTheme.headerGradientDecoration,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset("assets/media-files/WS_Logo_White_RGB-close.png"),
                  ),
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                          CustomWavesWidget(color: const Color.fromARGB(255, 74, 130, 226).withAlpha(100), reverse: true,),
                          CustomWavesWidget(color: const Color.fromARGB(255, 17, 48, 101).withAlpha(200), reverse: false,),
                        TabBar(
                          overlayColor: WidgetStatePropertyAll(Colors.transparent),
                          tabs: [
                          SizedBox(
                            height: 50,
                            child: Text("News")
                            ),
                          SizedBox(
                            height: 50,
                            child: Text("Results")),
                          SizedBox(
                            height: 50,
                            child: Text("History")),
                        ]),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  NewsPage(),
                  ResultsPage(),
                  HistoryPage(),
              ]),
            )
          ],
        ),
      )
    );
  }

  void changeTheme(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.fixed,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Settings",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark ?
              null : Colors.blue.shade900
              
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Dark mode"),
                  CupertinoSwitch(
                    value: theme.value == "dark",
                    onChanged: (newValue) {
                      theme.value = newValue ? "dark" : "light";
                    },
                  )
                ],
              ),
            ),
            Divider(),
          ],
        ),
        duration: Duration(seconds: 3),
      )
    );
  }
}

class CustomWavesWidget extends StatefulWidget  {
  const CustomWavesWidget({
    super.key, this.reverse = false, required this.color,
  });
  final bool reverse;
  final Color color;

  @override
  State<CustomWavesWidget> createState() => _CustomWavesWidgetState();
}

class _CustomWavesWidgetState extends State<CustomWavesWidget> with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: widget.reverse);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SizedBox(
          height: 110,
          width: double.maxFinite,
          child: CustomPaint(
            painter: CustomWaves(
              widget.color,
              transform: _animationController.value,
            ),
            size: Size.infinite,
          ),
        );
      },
    );
  }
}

class SettingsSnackBarContent extends StatefulWidget {
  const SettingsSnackBarContent({
    super.key,
    required this.theme,
  });

  final ValueNotifier<String> theme;

  @override
  State<SettingsSnackBarContent> createState() => _SettingsSnackBarContentState();
}

class _SettingsSnackBarContentState extends State<SettingsSnackBarContent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Settings",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Divider(),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Dark mode"),
              CupertinoSwitch(
                value: widget.theme.value == "dark",
                onChanged: (newValue) {
                  setState(() {
                    widget.theme.value = newValue ? "dark" : "light";
                  });
                },
              )
            ],
          ),
        ),
        Divider(),
      ],
    );
  }
}
