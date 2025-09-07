import 'package:edu_ws2022_niek_am/utils/json_reader.dart';
import 'package:edu_ws2022_niek_am/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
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
          padding: EdgeInsets.only(top: 20),
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            if (snapshot.data?[index % snapshot.data!.length] == null) return const SizedBox();

            final historyItem = (snapshot.data!.reversed.toList())[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 300,
                child: Row(
                  children: [
                    Column(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(Icons.circle_outlined,),
                           if (historyItem["title"] == "WorldSkills Competition 2022 Special Edition") Icon(Icons.circle, size: 12,),
                          ],
                        ),
                        Transform.scale(
                          scaleY: 1.02,
                          child: Transform.translate(
                          offset: Offset(0, 0.5),
                            child: Container(
                              width: 2,
                              height: 276,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryBlue,
                              ),
                              clipBehavior: Clip.hardEdge,
                            ),
                          ),
                        )
                      ],
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (historyItem["title"] != "WorldSkills Competition 2022 Special Edition")
                              Padding(
                                padding: const EdgeInsets.only(left: 4.0),
                                child: Text(historyItem["date"], style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 16)),
                              ),
                              Text(historyItem["title"], style: Theme.of(context).textTheme.headlineLarge),
                            ],
                          ),
                          SizedBox(
                            height: 200,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  flex: 1,
                                  child: SizedBox(
                                    width: 100,
                                    child: Image.asset("assets/media-files/image.png")
                                  )),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    historyItem["description"], 
                                    style: Theme.of(context).textTheme.bodyLarge,
                                    overflow: TextOverflow.visible,
                                  )
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      }
      );
  }
  
  Future<List<Map<String, dynamic>>> _getJson() async{
    final data  = await JsonReader.readJson("assets/media-files/data/history.json");
    return data;
  }
}
