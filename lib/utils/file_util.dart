import 'dart:io';

import 'package:path_provider/path_provider.dart';

class FileUtil {
  static void writeStringToFile(String fileName, String text) async {
    var tempDir = await getTemporaryDirectory();
    File saveFile = File(tempDir.path + '/$fileName');
    saveFile.writeAsStringSync(text);
  }
}
