import 'dart:convert';
import 'package:flutter/material.dart';
import 'widget_models.dart';

class EditorPage extends StatefulWidget {
   EditorPage({super.key});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  List<PageWidget> widgets = [];

  void addText() {
    widgets.add(PageWidget(
      type: "Text",
      props: {
        "text": "Welcome to Science",
        "fontSize": 22,
        "color": "#333333"
      },
    ));
    setState(() {});
  }

  void addImage() {
    widgets.add(PageWidget(
      type: "Image",
      props: {
        "url":
        "https://picsum.photos/200?random=${DateTime.now().millisecondsSinceEpoch}"
      },
    ));
    setState(() {});
  }

  void exportJson() {
    final jsonData = {
      "pageTitle": "My Lesson",
      "page_size_X": 800,
      "page_size_Y": 1000,
      "orientation": "portrait",
      "widgets": widgets.map((e) => e.toJson()).toList(),
    };

    debugPrint(jsonEncode(jsonData));
    ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text("JSON exported (check console)")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFFF0F0F0),


      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Flutter Book Editor",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: exportJson,
            icon:  Icon(Icons.save, color: Colors.black87),
          )
        ],
      ),


      body: Center(
        child: Container(
          width: 800,
          height: 1000,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: GridView.count(
            crossAxisCount: 2,
            padding:  EdgeInsets.all(16),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: widgets.map(renderWidget).toList(),
          ),
        ),
      ),


      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            mini: true,
            backgroundColor: Colors.deepPurple,
            onPressed: addText,
            child: Icon(Icons.text_fields),
          ),
           SizedBox(height: 10),
          FloatingActionButton(
            mini: true,
            backgroundColor: Colors.deepPurple,
            onPressed: addImage,
            child:  Icon(Icons.image),
          ),
        ],
      ),
    );
  }


  Widget renderWidget(PageWidget widget) {
    if (widget.type == "Text") {
      return Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          widget.props["text"],
          style: TextStyle(
            fontSize: widget.props["fontSize"].toDouble(),
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      );
    } else if (widget.type == "Image") {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.network(
          widget.props["url"],
          fit: BoxFit.cover,
        ),
      );
    }
    return  SizedBox();
  }
}
