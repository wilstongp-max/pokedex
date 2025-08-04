import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static initEnvironment() async {
    await dotenv.load(fileName: ".env");
  }

  //crear una variable estática
  static String pokeApiUrl =
      dotenv.env['POKE_API_URL'] ?? 'No existe el environment';
}
