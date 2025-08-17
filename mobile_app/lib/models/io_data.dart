class IOData {
  int id;
  String? description;
  String ioType; // DI, DO, AI, AO
  String pointTag;

  IOData({
    required this.id,
    this.description,
    required this.ioType,
    required this.pointTag,
  });

  factory IOData.fromJson(Map<String, dynamic> json) => IOData(
        id: json['id'],
        description: json['description'],
        ioType: json['io_type'],
        pointTag: json['tag_name'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'io_type': ioType,
        'tag_name': pointTag,
      };
}