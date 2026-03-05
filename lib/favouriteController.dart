import 'package:get_x/get.dart';

class FavouriteController extends GetxController {
  RxList<String> things = ['Bat', 'Ball', 'Wickets', 'Gloves'].obs;
  RxList FavThings = [].obs;
  addFavThings(String value) {
    FavThings.add(value);
  }

  removeFavThings(String value) {
    FavThings.remove(value);
  }
}
