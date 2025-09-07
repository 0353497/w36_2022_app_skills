import 'package:edu_ws2022_niek_am/pages/news_highlight_page.dart';
import 'package:edu_ws2022_niek_am/utils/json_reader.dart';
import 'package:edu_ws2022_niek_am/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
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
    return FutureBuilder(
      future: _getJson(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator(),);
        return ListView.builder(
          padding: EdgeInsets.only( top: 20),
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final article = snapshot.data![index];
            return NewsCard(article: article);
          },
        );
      }
      );
  }
  
  Future<List<Map<String, dynamic>>> _getJson() async{
    final data  = await JsonReader.readJson("assets/media-files/data/news.json");
    return data;
  }
}

class NewsCard extends StatelessWidget {
  const NewsCard({
    super.key,
    required this.article,
  });

  final Map<String, dynamic> article;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(24)
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => NewsHighlightPage(article: article)));
              },
              child: SizedBox(
                height: 100,
                child: Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: Image.asset("assets/${article["news"]}",fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                        return Center(child: Icon(Icons.error),);
                      },)),
                    Expanded(
                      flex: 2,
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(article["Title"],
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            article["Summary"],
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    )
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}