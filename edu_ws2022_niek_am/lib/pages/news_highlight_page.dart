import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NewsHighlightPage extends StatefulWidget {
  const NewsHighlightPage({super.key, required this.article});
  final Map<String, dynamic> article;
  
  @override
  State<NewsHighlightPage> createState() => _NewsHighlightPageState();
}

class _NewsHighlightPageState extends State<NewsHighlightPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;
      if (isDarkMode) SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
          statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
        ),
      );
    });
  }

  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.blue.shade900
        ),
        actions: [Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("News",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: isDarkMode ? Colors.white : Colors.blue.shade900,
          ),
          ),
        )],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.article["Title"], style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.blue.shade900
                ),),
                Text(widget.article["Summary"],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
                ),
                ClipRRect(
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: Image.asset("assets/image.png")
                  ),
                Text(widget.article["Content"],
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : Colors.black87,
                  ),
                ),
                Align(
                  child: Icon(Icons.thumb_up_outlined, 
                    color: isDarkMode ? Colors.white : Colors.blue.shade900,
                  ),
                )
              ],
            ),
          ),
        )
        ),
    );
  }
}