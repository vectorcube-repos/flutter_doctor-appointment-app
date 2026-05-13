import 'package:flutter_dotenv/flutter_dotenv.dart';

const String kDotenvAssetPath = 'assets/env/default.env';

Future<void> loadAppDotenv() async {
  await dotenv.load(fileName: kDotenvAssetPath);
}
