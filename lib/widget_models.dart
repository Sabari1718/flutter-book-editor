class PageWidget {
  final String type;
  final Map<String, dynamic> props;

  PageWidget({
    required this.type,
    required this.props,
  });


  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "props": props,
    };
  }


  factory PageWidget.fromJson(Map<String, dynamic> json) {
    return PageWidget(
      type: json["type"],
      props: Map<String, dynamic>.from(json["props"]),
    );
  }
}
