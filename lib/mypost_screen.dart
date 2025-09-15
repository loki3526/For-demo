import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'mypost_controller.dart';
import 'postcard.dart'; // Import your PostCard widget here

class MyPostScreen extends StatefulWidget {
  const MyPostScreen({Key? key}) : super(key: key);

  @override
  State<MyPostScreen> createState() => _MyPostScreenState();
}

class _MyPostScreenState extends State<MyPostScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final PostController controller = Get.put(PostController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    controller.loadDummyData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildStatItem(String title, String value, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: color),
        ),
        SizedBox(height: 0.5.h),
        Text(
          title,
          style: TextStyle(fontSize: 14.sp, color: Colors.black54, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Posts', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('Manage your posted leads', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.white)),
          ],
        ),
      ),
      body: Column(
        children: [
          // Stats Card
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4.w),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 5.w),
              child: Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Active Leads', controller.activePosts.length.toString(), Colors.blue),
                  _buildStatItem('Completed', controller.completedPosts.length.toString(), Colors.blue),
                  _buildStatItem('Total Value', '₹${controller.totalValue.value.toStringAsFixed(0)}', Colors.blue),
                ],
              )),
            ),
          ),

          // Search + Filter Row
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 2.w),
                      hintText: 'Search posts...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                    ),
                    onChanged: (value) {
                      controller.filterPosts(value);
                    },
                  ),
                ),
                SizedBox(width: 5.w),
                IconButton(
                  onPressed: () {
                    // You can add filter functionality here if needed
                  },
                  icon: const Icon(Icons.filter_alt_outlined),
                ),
              ],
            ),
          ),

          // TabBar
          TabBar(
            controller: _tabController,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black54,
            indicatorColor: Colors.blue,
            labelStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
            tabs: [
              Obx(() => Tab(text: 'Active (${controller.activePosts.length})')),
              Obx(() => Tab(text: 'Completed (${controller.completedPosts.length})')),
            ],
          ),

          // TabBarView with list of PostCards
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                Obx(() {
                  if (controller.activePosts.isEmpty) {
                    return Center(
                      child: Text('No Active Posts', style: TextStyle(fontSize: 16.sp, color: Colors.grey, fontWeight: FontWeight.w600)),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.activePosts.length,
                    itemBuilder: (context, index) {
                      final post = controller.activePosts[index];
                      return PostCard(
                        fromLocation: post.fromLocation,
                        toLocation: post.toLocation,
                        fare: post.fare,
                        parcelInfo: post.parcelInfo,
                        date: post.date,
                        time: post.time,
                        contact: post.contact,
                        pin: post.pin,
                      );
                    },
                  );
                }),
                Obx(() {
                  if (controller.completedPosts.isEmpty) {
                    return Center(
                      child: Text('No Completed Posts', style: TextStyle(fontSize: 16.sp, color: Colors.grey, fontWeight: FontWeight.w600)),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.completedPosts.length,
                    itemBuilder: (context, index) {
                      final post = controller.completedPosts[index];
                      return PostCard(
                        fromLocation: post.fromLocation,
                        toLocation: post.toLocation,
                        fare: post.fare,
                        parcelInfo: post.parcelInfo,
                        date: post.date,
                        time: post.time,
                        contact: post.contact,
                        pin: post.pin,
                      );
                    },
                  );
                }),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Adjust index for 'Post Lead'
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.view_list), label: "My Leads"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: "Post Lead"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: "Profile"),
        ],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black38,
        showUnselectedLabels: true,
      ),
    );
  }
}
