import 'package:get/get.dart';

class Post {
  final String fromLocation;
  final String toLocation;
  final String fare;
  final String parcelInfo;
  final String date;
  final String time;
  final String contact;
  final String pin;

  Post({
    required this.fromLocation,
    required this.toLocation,
    required this.fare,
    required this.parcelInfo,
    required this.date,
    required this.time,
    required this.contact,
    required this.pin,
  });
}

class PostController extends GetxController {
  var activePosts = <Post>[].obs;
  var completedPosts = <Post>[].obs;
  var totalValue = 0.0.obs;

  void loadDummyData() {
    activePosts.assignAll([
      Post(
        fromLocation: 'Datta nagar',
        toLocation: 'Bharti',
        fare: '1200.00',
        parcelInfo: 'Only Parcel',
        date: '2025-09-15',
        time: '3:36 PM',
        contact: '8459798950',
        pin: '2581',
      ),
      Post(
        fromLocation: 'Pune',
        toLocation: 'Nashik',
        fare: '1400.00',
        parcelInfo: 'Only Parcel',
        date: '2025-08-17',
        time: '5:06 PM',
        contact: '8459798950',
        pin: '1211',
      ),
      Post(
        fromLocation: 'Nashik',
        toLocation: 'Bharti',
        fare: '1100.00',
        parcelInfo: 'Only Parcel',
        date: '2025-07-14',
        time: '4:00 PM',
        contact: '8459798950',
        pin: '3684',
      ),
      // Add more active posts if needed
    ]);
    completedPosts.assignAll([
      // Add completed posts here if any
    ]);
    updateTotalValue();
  }

  void updateTotalValue() {
    double total = 0;
    for (var post in activePosts) {
      total += double.tryParse(post.fare) ?? 0;
    }
    for (var post in completedPosts) {
      total += double.tryParse(post.fare) ?? 0;
    }
    totalValue.value = total;
  }

  void filterPosts(String query) {
    // Implement filtering if required
  }
}
