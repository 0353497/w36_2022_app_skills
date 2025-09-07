import 'package:edu_ws2022_niek_am/pages/result_highlight_page.dart';
import 'package:edu_ws2022_niek_am/utils/json_reader.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResultsPage extends StatefulWidget {
  const ResultsPage({super.key});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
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
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Mock data"),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 3,
                    children: [
                      Icon(Icons.workspace_premium, color: Colors.amberAccent,),
                      Icon(Icons.workspace_premium, color: Colors.blueGrey,),
                      Icon(Icons.workspace_premium, color: Colors.brown.shade300,),
                      Icon(Icons.workspace_premium, color: Colors.grey,),
                    ],
                  )
                ],
              ),
            ),
           Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(0),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final result = snapshot.data![index];
                  final gold = result["categories"]["gold"]as List;
                  final silver = result["categories"]["silver"] as List;
                  final bronze = result["categories"]["bronze"] as List;
                  final excellence = result["categories"]["excellence"] as List;
              
                  
                  return NewCard(result: result, gold: gold, silver: silver, bronze: bronze, excellence: excellence, index: index,);
                },
              ),
            ),
          ],
        );
      }
      );
  }
  
  Future<List<Map<String, dynamic>>> _getJson() async{
    final data  = await JsonReader.readJson("assets/media-files/data/result.json");
    return data;
  }
}

class NewCard extends StatelessWidget {
  const NewCard({
    super.key,
    required this.result,
    required this.gold,
    required this.silver,
    required this.bronze,
    required this.excellence,
    required this.index,
  });

  final Map<String, dynamic> result;
  final List gold;
  final List silver;
  final List bronze;
  final List excellence;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 0,
        child: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ResultHighlightPage(data: result)));
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 5,
                  children: [
                    Image.network(
                      result["flag"],
                      width: 53,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 53,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(Icons.flag, size: 20, color: Colors.grey),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(result["country"],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20
                        ),
                        ),
                        Text("#${index+1}", style: TextStyle(
                          color: Colors.blue.shade900,
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                        ),),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  width: 130,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("${gold.length}", style: TextStyle(color: Colors.amberAccent),),
                      Text("${silver.length}", style: TextStyle(color: Colors.blueGrey),),
                      Text("${bronze.length}", style: TextStyle(color: Colors.brown.shade300),),
                      Text("${excellence.length}", style: TextStyle(color: Colors.grey),),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}