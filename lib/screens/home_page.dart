import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<String> getUsername() async {
    await Future.delayed(Duration(seconds: 2));
    return "AK";
  }

  Stream<String> getUsernameUpdates() async* {
    for (int i = 0; i < 5; i++) {
      await Future.delayed(Duration(seconds: 1));
      yield "AK $i";
    }
  }
  @override
  Widget build(BuildContext context) {
    // This is Home page changes by ABC Devs
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Center(
            child: Text('Welcome to the Home Page!'),
          ),

          FutureBuilder(
            future: getUsername(),
            builder: (context, AsyncSnapshot<String> asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (asyncSnapshot.hasError) {
                return Text('Error: ${asyncSnapshot.error}');
              } else if (!asyncSnapshot.hasData) {
                return const Text('No data available');
              }
              return Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  asyncSnapshot.data ?? '',
                  style: TextStyle(color: Colors.white, fontSize: 20.sp),
                ),
              );
            },
          ),
          SizedBox(height: 20.h),

          StreamBuilder(
            stream: getUsernameUpdates(),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (asyncSnapshot.hasError) {
                return Text('Error: ${asyncSnapshot.error}');
              } else if (!asyncSnapshot.hasData) {
                return const Text('No data available');
              }
              return Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  asyncSnapshot.data ?? '',
                  style: TextStyle(color: Colors.white, fontSize: 20.sp),
                ),
              );
            },
          ),
          SizedBox(height: 20.h),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.notification);
            },
            child: const Text('Go to Notification Page'),
          ),
        ],
      )
    );
  }
}