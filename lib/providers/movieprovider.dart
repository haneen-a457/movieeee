import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/moviemodel.dart';
import 'package:flutter_application_1/services/movieservice.dart';

class Movieprovider extends ChangeNotifier {
  Movies? moviesObject;
  Future<void> RequestMovies() async {
    moviesObject = await Movieservice.RequestMovies();
    notifyListeners();
  }
}
