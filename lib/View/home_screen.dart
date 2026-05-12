import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Provider/image_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ImageProviderClass>().fetchImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ImageProviderClass>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Image Gallery",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.menu, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

      body: Consumer<ImageProviderClass>(
        builder: (BuildContext context, provider, Widget? child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (provider.imageList.isEmpty) {
            return Center(child: Text("No Found Products"));
          }

          return ListView.builder(
            itemCount: provider.imageList.length,

            itemBuilder: (context, index) {
              final image = provider.imageList[index];

              return Card(
                shadowColor: Colors.grey[200],
                elevation: 5,
                margin: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      image.downloadUrl ?? "Reload",
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            image.author ?? "Unknown",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text("ID : ${image.id}"),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
