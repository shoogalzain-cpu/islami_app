class RadioResponseModel {
  List<Radios>? radios;

  RadioResponseModel({this.radios});

  RadioResponseModel.fromJson(dynamic json) {
    if (json['radios'] != null) {
      radios = [];
      json['radios'].forEach((v) {
        radios?.add(Radios.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (radios != null) {
      map['radios'] = radios?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Radios {
  int? id;
  String? name;
  String? Url;
  String? recentDate;

  Radios({this.id, this.name, this.Url, this.recentDate});

  Radios.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    Url = json['Url'];
    recentDate = json['recent_date'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['Url'] = Url;
    map['recent_date'] = recentDate;
    return map;
  }
}
