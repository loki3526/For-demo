import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class PostCard extends StatelessWidget {
  final String fromLocation;
  final String toLocation;
  final String fare;
  final String parcelInfo;
  final String date;
  final String time;
  final String contact;
  final String pin;

  const PostCard({
    Key? key,
    required this.fromLocation,
    required this.toLocation,
    required this.fare,
    required this.parcelInfo,
    required this.date,
    required this.time,
    required this.contact,
    required this.pin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.w)),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.navigation_outlined, color: Colors.green, size: 6.w),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    fromLocation,
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 1.5.w),
                Icon(Icons.location_on, color: Colors.red, size: 6.w),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    toLocation,
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 2.w),
                Text(
                  '₹$fare',
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.green),
                ),
                Spacer(),
                Icon(Icons.more_vert),
              ],
            ),
            SizedBox(height: 1.h),

            // Parcel info
            Row(
              children: [
                Icon(Icons.directions_car, color: Colors.red, size: 5.w),
                SizedBox(width: 2.w),
                Text(parcelInfo, style: TextStyle(fontSize: 14.sp)),
              ],
            ),
            SizedBox(height: 1.h),

            // Date & Time
            Row(
              children: [
                Icon(Icons.calendar_today, size: 5.w),
                SizedBox(width: 2.w),
                Text(date, style: TextStyle(fontSize: 14.sp)),
                SizedBox(width: 10.w),
                Icon(Icons.access_time, size: 5.w),
                SizedBox(width: 2.w),
                Text(time, style: TextStyle(fontSize: 14.sp)),
              ],
            ),
            SizedBox(height: 1.h),

            // Contact & PIN
            Row(
              children: [
                Icon(Icons.phone, size: 5.w),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    contact,
                    style: TextStyle(fontSize: 14.sp),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 1.w),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 0.5.h, horizontal: 3.w),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  child: Text(
                    'PIN: $pin',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.orange.shade900,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
