import 'package:bestBrain/utils/email_util.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';

class HtmlPage extends StatefulWidget {
  final title;
  final path;

  HtmlPage({required this.title, required this.path});

  @override
  _HtmlPageState createState() => new _HtmlPageState();
}

class _HtmlPageState extends State<HtmlPage> {
  Future<String> _loadHtml() async {
    return rootBundle.loadString(widget.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(widget.title),
        systemOverlayStyle: SystemUiOverlayStyle(statusBarBrightness: Brightness.light),
        backgroundColor: Colors.white,
        titleTextStyle: TextStyle(fontSize: 18, color: Colors.black),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: FutureBuilder(
        future: _loadHtml(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return hasDataWidget(context, snapshot.data);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget hasDataWidget(BuildContext context, data) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(10),
            child: Html(
              data: data,
              onLinkTap: (url, attributes, element) {
                if (url?.startsWith('mailto:') == true) sendEmail(context, address: url);
              },
            ),
          ),
          TmpAdMobBanner(),
        ],
      ),
    );
  }
}
