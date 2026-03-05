import 'package:fav_getx/favouriteController.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FavouriteController controller = Get.put(FavouriteController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        centerTitle: true,
        title: Text(
          'Favourite List',
          style: GoogleFonts.poppins(color: Colors.black),
        ),
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.things.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                onTap: () {
                  String CurrentItem = controller.things[index].toString();
                  if (controller.FavThings.contains(CurrentItem)) {
                    controller.removeFavThings(CurrentItem);
                  } else {
                    controller.addFavThings(CurrentItem);
                  }
                },
                title: Text(controller.things[index].toString()),
                trailing: Obx(
                  () => Icon(
                    Icons.favorite,
                    color:
                        controller.FavThings.contains(
                          controller.things[index].toString(),
                        )
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
