import 'package:flutter/material.dart';

import 'services/api_services.dart';

import 'series_detail.dart';
 
void main() {

  runApp(const BLSeriesApp());

}
 
class BLSeriesApp extends StatelessWidget {

  const BLSeriesApp({super.key});
 
  @override

  Widget build(BuildContext context) {

    return const MaterialApp(

      debugShowCheckedModeBanner: false,

      home: BLSeriesListPage(),

    );

  }

}
 
class BLSeriesListPage extends StatefulWidget {

  const BLSeriesListPage({super.key});
 
  @override

  State<BLSeriesListPage> createState() => _BLSeriesListPageState();

}
 
class _BLSeriesListPageState extends State<BLSeriesListPage> {

  final TextEditingController _controller = TextEditingController();

  late Future<List<dynamic>> series;
 
  @override

  void initState() {

    super.initState();

    series = ApiServices.searchBLSeries('boys love');

  }
 
  void searchSeries() {

    if (_controller.text.isEmpty) return;
 
    setState(() {

      series = ApiServices.searchBLSeries(_controller.text);

    });

  }
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Boys\' Love (BL) Series'),

        centerTitle: true,

      ),

      body: Column(

        children: [

          Padding(

            padding: const EdgeInsets.all(12),

            child: TextField(

              controller: _controller,

              decoration: const InputDecoration(

                hintText: 'Search BL series',

                prefixIcon: Icon(Icons.search),

                border: OutlineInputBorder(),

              ),

              onSubmitted: (_) => searchSeries(),

            ),

          ),
 
          Expanded(

            child: FutureBuilder<List<dynamic>>(

              future: series,

              builder: (context, snapshot) {

                if (snapshot.hasData) {

                  return ListView.builder(

                    itemCount: snapshot.data!.length,

                    itemBuilder: (context, index) {

                      final item = snapshot.data![index];
 
                      return ListTile(

                        leading: item['Poster'] != 'N/A'

                            ? Image.network(

                                item['Poster'],

                                width: 50,

                                fit: BoxFit.cover,

                              )

                            : const Icon(Icons.image_not_supported),

                        title: Text(item['Title']),

                        subtitle: Text(item['Year']),

                        trailing: const Icon(Icons.chevron_right),

                        onTap: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) => SeriesDetailPage(

                                imdbID: item['imdbID'],

                              ),

                            ),

                          );

                        },

                      );

                    },

                  );

                } else if (snapshot.hasError) {

                  return const Center(

                    child: Text('Error loading series'),

                  );

                }

                return const Center(

                  child: CircularProgressIndicator(),

                );

              },

            ),

          ),

        ],

      ),

    );

  }

}

 