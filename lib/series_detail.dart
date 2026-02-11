import 'package:flutter/material.dart';

import 'services/api_services.dart';
 
class SeriesDetailPage extends StatelessWidget {

  final String imdbID;
 
  const SeriesDetailPage({super.key, required this.imdbID});
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Series Detail'),

      ),

      body: FutureBuilder<Map<String, dynamic>>(

        future: ApiServices.getSeriesDetail(imdbID),

        builder: (context, snapshot) {

          if (snapshot.hasData) {

            final series = snapshot.data!;
 
            return SingleChildScrollView(

              padding: const EdgeInsets.all(16),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Center(

                    child: series['Poster'] != 'N/A'

                        ? Image.network(

                            series['Poster'],

                            height: 300,

                          )

                        : const Icon(Icons.image_not_supported, size: 100),

                  ),
 
                  const SizedBox(height: 16),
 
                  Text(

                    series['Title'],

                    style: const TextStyle(

                      fontSize: 24,

                      fontWeight: FontWeight.bold,

                    ),

                  ),
 
                  const SizedBox(height: 8),
 
                  Text('Year: ${series['Year']}'),

                  Text('Genre: ${series['Genre']}'),

                  Text('Total Seasons: ${series['totalSeasons'] ?? '-'}'),

                  Text('IMDb Rating: ${series['imdbRating']}'),
 
                  const SizedBox(height: 16),
 
                  const Text(

                    'Story',

                    style: TextStyle(

                      fontSize: 18,

                      fontWeight: FontWeight.bold,

                    ),

                  ),
 
                  const SizedBox(height: 8),
 
                  Text(series['Plot']),
 
                  const SizedBox(height: 16),
 
                  const Text(

                    'Cast',

                    style: TextStyle(

                      fontSize: 18,

                      fontWeight: FontWeight.bold,

                    ),

                  ),
 
                  const SizedBox(height: 8),
 
                  Text(series['Actors']),

                ],

              ),

            );

          }
 
          if (snapshot.hasError) {

            return const Center(

              child: Text('Error loading detail'),

            );

          }
 
          return const Center(

            child: CircularProgressIndicator(),

          );

        },

      ),

    );

  }

}

 