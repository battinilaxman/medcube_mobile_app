import 'package:flutter/material.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';

class AllNotificationScreen extends StatefulWidget {
  const AllNotificationScreen({super.key});

  @override
  State<AllNotificationScreen> createState() => _AllNotificationScreenState();
}

class _AllNotificationScreenState extends State<AllNotificationScreen> {
  List<Map<String, dynamic>> todayList = [
    {
      "title": "New Transport Assigned",
      "body": "You have been assigned Transport 175.",
      "time": "2 min ago",
      "read": false,
    },
    {
      "title": "Message from Operator",
      "body": "Please update your flight status.",
      "time": "1 hr ago",
      "read": false,
    },
  ];

  List<Map<String, dynamic>> yesterdayList = [
    {
      "title": "Case Updated",
      "body": "Transport 214 timeline updated.",
      "time": "Yesterday",
      "read": true,
    },
  ];

  void markAllAsRead() {
    setState(() {
      for (var n in todayList) n["read"] = true;
      for (var n in yesterdayList) n["read"] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,

      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          t.notificationsTitle,
          style: ThemeConfig.primary20medium,
        ),
        actions: [
          TextButton(
            onPressed: markAllAsRead,
            child: Text(
              t.notificationsMarkAll,
              style: ThemeConfig.secondary14medium
            ),
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- TODAY ----------------
            if (todayList.isNotEmpty)
              Text(
                t.notificationToday,
                style: ThemeConfig.black16medium,
              ),

            SizedBox(height: h * 0.02),

            ...todayList.map((e) => notificationCard(e)),

            SizedBox(height: h * 0.05),
            // ---------------- YESTERDAY ----------------
            if (yesterdayList.isNotEmpty)
              Text(
                t.notificationYesterday,
                style: ThemeConfig.black16medium,
              ),

            SizedBox(height: h * 0.02),

            ...yesterdayList.map((e) => notificationCard(e)),

            SizedBox(height: h * 0.05),
            if (todayList.isEmpty && yesterdayList.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: Text(
                    t.notificationsEmpty,
                    style: ThemeConfig.black16light,
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }

  // ---------------- Notification Card ----------------
  Widget notificationCard(Map<String, dynamic> data,) {
    final h = MediaQuery.of(context).size.height;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: data["read"]
            ? Color(0xffF1F4F6)
            : ThemeConfig.appColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: ThemeConfig.appColorLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.notifications, color: Colors.white, size: 24),
          ),

          const SizedBox(width: 12),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data["title"],
                  style: ThemeConfig.black16medium,
                ),
                SizedBox(height: h * 0.02),
                Text(
                  data["body"],
                  style: ThemeConfig.black14light,
                ),
                SizedBox(height: h * 0.02),

                Text(
                  data["time"],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),

          // Unread Dot
          if (!data["read"])
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}

