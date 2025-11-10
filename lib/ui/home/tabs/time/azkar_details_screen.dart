import 'package:flutter/material.dart';
import 'package:islami_app/model/azkar_model.dart';
import 'package:islami_app/utils/app_colors.dart';

class AzkarDetailsScreen extends StatefulWidget {
  final String type;

  const AzkarDetailsScreen({super.key, required this.type});

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}

class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  late Future<List<AzkarModel>> azkarFuture;

  @override
  void initState() {
    super.initState();

    azkarFuture = AzkarModel.loadAzkarContents(widget.type);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.type), // 👈 عرض الاسم بالعربي
      ),
      body: FutureBuilder<List<AzkarModel>>(
        future: azkarFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Azkar Found"));
          }

          final azkarList = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: azkarList.length,
            itemBuilder: (context, index) {
              final item = azkarList[index];

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.category != null)
                      Text(
                        item.category!,
                        style: const TextStyle(
                          color: Colors.brown,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),

                    const SizedBox(height: 10),

                    Text(
                      item.content ?? "No content",
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: Colors.brown, fontSize: 20),
                    ),

                    const SizedBox(height: 12),

                    if (item.count != null)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "التكرار: ${item.count}",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),

                    if (item.reference != null && item.reference!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          item.reference!,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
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
