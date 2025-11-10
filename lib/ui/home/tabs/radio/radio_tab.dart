import 'package:flutter/material.dart';
import 'package:islami_app/Api/api_manager.dart';
import 'package:islami_app/model/RadioReceiterModel.dart';
import 'package:islami_app/ui/home/tabs/radio/radio_reciters_widget.dart';
import 'package:islami_app/ui/home/tabs/radio/radio_tap_widget.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(7.0),
      child: Column(
        children: [
          // 🔹 التابات
          Row(
            children: [
              Expanded(
                child: RadioTapWidget(
                  title: 'Radio',
                  active: selectedIndex == 0,
                  onTap: () {
                    if (selectedIndex == 0) return;
                    setState(() {
                      selectedIndex = 0;
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: RadioTapWidget(
                  title: 'Reciters',
                  active: selectedIndex == 1,
                  onTap: () {
                    if (selectedIndex == 1) return;
                    setState(() {
                      selectedIndex = 1;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // 🔥 المحتوى (هنا الربط الحقيقي)
          Expanded(
            child: FutureBuilder<RadioReceiterModel>(
              future: ApiManager.getAllData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Something went wrong '));
                }
                if (!snapshot.hasData) {
                  return const Center(child: Text('No data'));
                }
                final data = snapshot.data!;
                final itemCount =
                    selectedIndex == 0
                        ? (data.radioResponseModel.radios!.length ?? 0)
                        : (data.receitersResponseeModel.reciters?.length ?? 0);

                return ListView.builder(
                  itemCount: itemCount,
                  itemBuilder: (context, index) {
                    if (selectedIndex == 0) {
                      var radio = data.radioResponseModel.radios![index];
                      return RadioRecitersWidget(
                        sheikName: radio.name ?? 'Unknow',
                        audioUrl: radio.Url ?? 'test$index',
                      );
                    } else {
                      var receiter =
                          data.receitersResponseeModel.reciters![index];
                      String url = '';
                      if (receiter.moshaf != null &&
                          receiter.moshaf!.isNotEmpty) {
                        url = '${receiter.moshaf![0].server}001.mp3';
                      }
                      return RadioRecitersWidget(
                        sheikName: receiter.name ?? 'Unknown',
                        audioUrl: url,
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
