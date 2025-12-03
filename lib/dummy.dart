// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:medcub/core/const_img.dart';
// // import 'package:medcub/core/theme.dart';
// // import 'package:medcub/l10n/app_localizations.dart';
// // import 'package:medcub/models/transport_model.dart';
// // import 'package:medcub/modules/home/data/transport_provider.dart';
// // import 'package:stream_chat_flutter/stream_chat_flutter.dart';
// // import 'package:medcub/modules/profile/views/profile_view.dart';

// // // ⭐ Transport Provider & Model

// // class HomeScreen extends ConsumerWidget {
// //   final StreamChatClient client;
// //   const HomeScreen({super.key, required this.client});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final t = AppLocalizations.of(context)!;
// //     final h = MediaQuery.of(context).size.height;

// //     // ⭐ Watching API response
// //     final transportState = ref.watch(transportProvider);

// //     return Scaffold(
// //       backgroundColor: ThemeConfig.whiteColor,
// //       body: SafeArea(
// //         child: Column(
// //           children: [
// //             // ---- TOP HEADER ----
// //             Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),
// //                   GestureDetector(
// //                     onTap: () {
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                           builder: (_) => ProfileView(client: client),
// //                         ),
// //                       );
// //                     },
// //                     child: Container(
// //                       height: h * 0.05,
// //                       decoration: BoxDecoration(
// //                         border: Border.all(color: Colors.grey.shade300),
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                       child: Padding(
// //                         padding: const EdgeInsets.symmetric(horizontal: 12),
// //                         child: Row(
// //                           children: [
// //                             Text("John Connor", style: ThemeConfig.black14large),
// //                             const SizedBox(width: 8),
// //                             CircleAvatar(
// //                               radius: h * 0.015,
// //                               backgroundImage: AssetImage(Images.profile_image),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             Divider(height: h * 0.01, thickness: 1),

// //             // ⭐ API DATA HANDLING
// //             Expanded(
// //               child: transportState.when(
// //                 loading: () => const Center(
// //                   child: CircularProgressIndicator(color: Colors.green),
// //                 ),
// //                 error: (e, st) => Center(
// //                   child: Text("Error loading transports",
// //                       style: ThemeConfig.black16medium),
// //                 ),
// //                 data: (list) =>
// //                     _buildTransportList(context, list, t, h),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ⭐ Format date + time
// //   String formatDateTime(DateTime? dt) {
// //     if (dt == null) return "";
// //     final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
// //     final minute = dt.minute.toString().padLeft(2, '0');
// //     final period = dt.hour >= 12 ? "PM" : "AM";

// //     return "${dt.day.toString().padLeft(2, '0')} "
// //         "${_month(dt.month)} "
// //         "${dt.year} • "
// //         "$hour:$minute $period";
// //   }

// //   String _month(int m) {
// //     const months = [
// //       "Jan","Feb","Mar","Apr","May","Jun",
// //       "Jul","Aug","Sep","Oct","Nov","Dec"
// //     ];
// //     return months[m - 1];
// //   }

// //   // ⭐ Builds the UI using API list
// //   Widget _buildTransportList(
// //     BuildContext context,
// //     List<Transportmodel> list,
// //     AppLocalizations t,
// //     double h,
// //   ) {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           SizedBox(height: h * 0.01),

// //           Text(t.homeWelcome("John"), style: ThemeConfig.grey30bold),
// //           SizedBox(height: h * 0.02),

// //           Text(t.homeAcceptedTransport, style: ThemeConfig.black16light),
// //           SizedBox(height: h * 0.02),

// //           // ⭐ ACTIVE TRANSPORT LIST (API)
// //           if (list.isNotEmpty)
// //             ...list.map((t) => TransportCard(
// //                   title: "Transport ${t!.transportId} - ${t.alarmCenter}",
// //                   badgeCount: 1,
// //                   date: "${t.from} → ${t.to}",
// //                   timeRange:
// //                       "${formatDateTime(t.timeStart)} – ${formatDateTime(t.timeEnd)}",
// //                   timelineStatus: t.contextualStatus ?? "",
// //                   timelinePercent: "",  // keep UI same
// //                   description: t.stepLevel ?? "",
// //                 ))
// //           else
// //             Text("No active transports found",
// //                 style: ThemeConfig.black16medium),

// //           SizedBox(height: h * 0.03),

// //           // Requested UI remains same (if needed)
// //           Text(t.homeRequestedTransport, style: ThemeConfig.black16light),
// //           SizedBox(height: h * 0.03),

// //           // UI already exists – no API here
// //           TransportCard(
// //             title: "Transport 214 - Alarm Center X",
// //             badgeCount: 2,
// //             date: "Madrid, ES → Stockholm, SE",
// //             timeRange: "15 Oct 2024 • 10:30 AM – 17 Oct 2024 • 05:45 PM",
// //             timelineStatus: "",
// //             timelinePercent: "",
// //             description: "",
// //             showTimeline: false,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ------------------- UPDATED TRANSPORT CARD -------------------

// // class TransportCard extends StatelessWidget {
// //   final String title;
// //   final int badgeCount;
// //   final String date;
// //   final String timeRange;   // ⭐ NEW
// //   final String timelineStatus;
// //   final String timelinePercent;
// //   final String description;
// //   final bool showTimeline;

// //   const TransportCard({
// //     super.key,
// //     required this.title,
// //     required this.badgeCount,
// //     required this.date,
// //     required this.timeRange,   // ⭐ NEW
// //     required this.timelineStatus,
// //     required this.timelinePercent,
// //     required this.description,
// //     this.showTimeline = true,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final h = MediaQuery.of(context).size.height;

// //     return Container(
// //       margin: const EdgeInsets.only(bottom: 16),
// //       padding: const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         color: ThemeConfig.appColor,
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // ⭐ Title + Badge
// //           Row(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Expanded(child: Text(title, style: ThemeConfig.white16bold)),
// //               CircleAvatar(
// //                 radius: 12,
// //                 backgroundColor: Colors.red,
// //                 child: Text(
// //                   badgeCount.toString(),
// //                   style: ThemeConfig.white14bold,
// //                 ),
// //               ),
// //               const SizedBox(width: 6),
// //               Icon(Icons.chevron_right, color: Colors.white, size: 26),
// //             ],
// //           ),

// //           SizedBox(height: h * 0.01),

// //           // ⭐ From → To
// //           Text(date, style: ThemeConfig.white14light),

// //           SizedBox(height: h * 0.005),

// //           // ⭐ Time Range (NEW)
// //           Text(
// //             timeRange,
// //             style: const TextStyle(
// //               fontSize: 13,
// //               color: Colors.white70,
// //               fontWeight: FontWeight.w500,
// //             ),
// //           ),

// //           if (showTimeline) ...[
// //             SizedBox(height: h * 0.01),
// //             Container(
// //               padding:
// //                   const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(20),
// //               ),
// //               child: Text(
// //                 "$timelineStatus ",
// //                 style: const TextStyle(
// //                   fontSize: 12,
// //                   color: Colors.green,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //             ),

// //             SizedBox(height: h * 0.01),
// //             Text(description, style: ThemeConfig.white14light),
// //           ],
// //         ],
// //       ),
// //     );
// //   }
// // }





// // class BottomNavBar extends StatelessWidget {
// //   final int currentIndex;
// //   final Function(int) onTap;

// //   const BottomNavBar({
// //     super.key,
// //     required this.currentIndex,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final t = AppLocalizations.of(context)!;

// //     return Container(
// //       height: 120,
// //       decoration: const BoxDecoration(
// //         gradient: LinearGradient(
// //           colors: [Color(0xff008000), Color(0xff41AF5F), Color(0xff91C855)],
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //         ),
// //         borderRadius: BorderRadius.only(
// //           topLeft: Radius.circular(32),
// //           topRight: Radius.circular(32),
// //         ),
// //       ),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //         children: [
// //           _item(Icons.home, t.navHome, 0),
// //           _item(Icons.flight_takeoff, t.navTransports, 1),
// //           _item(Icons.message, t.navMessages, 2),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _item(IconData icon, String label, int index) {
// //     bool active = currentIndex == index;

// //     return GestureDetector(
// //       onTap: () => onTap(index),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const SizedBox(height: 10),
// //           Icon(
// //             icon,
// //             size: 28,
// //             color: active ? Colors.white : Colors.white70,
// //           ),
// //           const SizedBox(height: 5),
// //           Text(
// //             label,
// //             style: TextStyle(
// //               color: active ? Colors.white : Colors.white70,
// //               fontSize: 14,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //           const SizedBox(height: 40),
// //         ],
// //       ),
// //     );
// //   }
// // }


// // //trasport details with integration
// // class TransportDetails extends StatefulWidget {
// //   final StreamChatClient client;
// //   final Transportmodel transport;

// //   const TransportDetails({
// //     super.key,
// //     required this.client,
// //     required this.transport,
// //   });

// //   @override
// //   State<TransportDetails> createState() => _TransportDetailsState();
// // }

// // class _TransportDetailsState extends State<TransportDetails> {
// //   String formatDateTime(DateTime? dt) {
// //     if (dt == null) return "";
// //     final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
// //     final minute = dt.minute.toString().padLeft(2, '0');
// //     final period = dt.hour >= 12 ? "PM" : "AM";

// //     return "${dt.day.toString().padLeft(2, '0')} "
// //         "${_month(dt.month)} "
// //         "${dt.year} • "
// //         "$hour:$minute $period";
// //   }

// //   String _month(int m) {
// //     const months = [
// //       "Jan","Feb","Mar","Apr","May","Jun",
// //       "Jul","Aug","Sep","Oct","Nov","Dec",
// //     ];
// //     return months[m - 1];
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final t = AppLocalizations.of(context)!;
// //     final h = MediaQuery.of(context).size.height;
// //     final item = widget.transport;

// //     return Scaffold(
// //       backgroundColor: ThemeConfig.whiteColor,

// //       appBar: AppBar(
// //   backgroundColor: ThemeConfig.whiteColor,
// //   surfaceTintColor: Colors.transparent,
// //   automaticallyImplyLeading: false,
// //   elevation: 0,
// //   toolbarHeight: kToolbarHeight,
// //   bottom: PreferredSize(
// //     preferredSize: const Size.fromHeight(1),
// //     child: Container(
// //       height: 1,
// //       color: Colors.grey.shade300,
// //     ),
// //   ),
// //   title: Row(
// //     mainAxisAlignment: MainAxisAlignment.center,
// //     children: [
// //       // ✅ ACCEPT BUTTON
// //       GestureDetector(
// //         onTap: () {
// //           // TODO: handle accept tap
// //         },
// //         child: Container(
// //           height: kToolbarHeight * 0.6,
// //           padding: const EdgeInsets.symmetric(horizontal: 18),
// //           decoration: BoxDecoration(
// //             color: ThemeConfig.appColor,
// //             borderRadius: BorderRadius.circular(12),
// //           ),
// //           alignment: Alignment.center,
// //           child: Text(
// //             "Accept",
// //             style: ThemeConfig.white16medium, // or your white text style
// //           ),
// //         ),
// //       ),

// //       const SizedBox(width: 12),

// //       // ✅ REJECT BUTTON
// //       GestureDetector(
// //         onTap: () {
// //           // TODO: handle reject tap
// //         },
// //         child: Container(
// //           height: kToolbarHeight * 0.6,
// //           padding: const EdgeInsets.symmetric(horizontal: 18),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(12),
// //             border: Border.all(color: ThemeConfig.appColor),
// //           ),
// //           alignment: Alignment.center,
// //           child: Text(
// //             "Reject",
// //             style: ThemeConfig.black14medium.copyWith(
// //               color: ThemeConfig.appColor,
// //             ),
// //           ),
// //         ),
// //       ),
// //     ],
// //   ),
// // ),

// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [

// //           // ------------------ FIXED HEADER CONTENT ------------------
// //           Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 16),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 SizedBox(height: h * 0.02),
// //                 Text(
// //                   "${t.tsCaseReference}: ${item.caseReference ?? ""}",
// //                   style: ThemeConfig.black24medium,
// //                 ),
// //                 SizedBox(height: h * 0.01),
// //                 Text(
// //                   "${t.tsTransportNumber} ${item.transportId}",
// //                   style: ThemeConfig.black16light,
// //                 ),
// //                 SizedBox(height: h * 0.02),
// //               ],
// //             ),
// //           ),

// //           // ------------------ SCROLLABLE AREA ONLY FOR CARDS ------------------
// //           Expanded(
// //             child: SingleChildScrollView(
// //               child: Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Column(
// //                   children: [
// //                     ExpandableBlueCard(
// //                       title: t.tsOverview,
// //                       subtitle:
// //                           "${item.from}, ${formatDateTime(item.timeStart)} → ${item.to}, ${formatDateTime(item.timeEnd)}",
// //                       expandedContent: Column(
// //                         children: [
// //                           travelPlanContent(context, item.contextualStatus ?? ""),
// //                         ],
// //                       ),
// //                     ),

// //                     ExpandableBlueCard(
// //                       title: t.tsMedicalInformation,
// //                       subtitle: "Step ${item.stepLevel} – Airline, Stretcher",
// //                       expandedContent: Column(
// //                         children: [
// //                           travelPlanContent(context, item.contextualStatus ?? ""),
// //                         ],
// //                       ),
// //                     ),

// //                     ExpandableBlueCard(
// //                       title: t.tsRepatriationInformation,
// //                       subtitle: "Traveled Alone, 1",
// //                       expandedContent: Column(
// //                         children: [
// //                           travelPlanContent(context, item.contextualStatus ?? ""),
// //                         ],
// //                       ),
// //                     ),

// //                     ExpandableBlueCard(
// //                       title: t.tsTravelPlan,
// //                       subtitle: "Traveled Alone, 1",
// //                       expandedContent: Column(
// //                         children: [
// //                           travelPlanContent(context, item.contextualStatus ?? ""),
// //                         ],
// //                       ),
// //                     ),

// //                     SizedBox(height: h * 0.04),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:medcub/core/theme.dart';
// import 'package:medcub/l10n/app_localizations.dart';
// import 'package:medcub/models/transport_model.dart';
// import 'package:medcub/models/transport_details_model.dart' as td;
// import 'package:medcub/modules/home/view/TransportFullScreen.dart';
// import 'package:medcub/modules/transport_details/data/transport_details_provider.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:stream_chat_flutter/stream_chat_flutter.dart';

// class TransportDetails extends ConsumerStatefulWidget {
//   final StreamChatClient client;
//   final Transportmodel transport;

//   const TransportDetails({
//     super.key,
//     required this.client,
//     required this.transport,
//   });

//   @override
//   ConsumerState<TransportDetails> createState() => _TransportDetailsState();
// }

// class _TransportDetailsState extends ConsumerState<TransportDetails> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref
//           .read(transportDetailsProvider.notifier)
//           .load(widget.transport.transportId.toString());
//     });
//   }

//   String formatDateTime(DateTime? dt) {
//     if (dt == null) return "";
//     final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
//     final minute = dt.minute.toString().padLeft(2, '0');
//     final period = dt.hour >= 12 ? "PM" : "AM";

//     return "${dt.day.toString().padLeft(2, '0')} "
//         "${_month(dt.month)} "
//         "${dt.year} • $hour:$minute $period";
//   }

//   String _month(int m) {
//     const months = [
//       "Jan",
//       "Feb",
//       "Mar",
//       "Apr",
//       "May",
//       "Jun",
//       "Jul",
//       "Aug",
//       "Sep",
//       "Oct",
//       "Nov",
//       "Dec"
//     ];
//     return months[m - 1];
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context)!;
//     final h = MediaQuery.of(context).size.height;

//     final detailsState = ref.watch(transportDetailsProvider);

//     return Scaffold(
//       backgroundColor: ThemeConfig.whiteColor,
//       appBar: AppBar(
//         backgroundColor: ThemeConfig.whiteColor,
//         elevation: 0,
//         automaticallyImplyLeading: true,
//         centerTitle: true,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _buildAcceptButton(),
//             const SizedBox(width: 12),
//             _buildRejectButton(),
//           ],
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(height: 1, color: Colors.grey.shade300),
//         ),
//       ),
//       body: detailsState.when(
//         loading: () => _buildShimmerPage(context),
//         error: (_, __) =>
//             const Center(child: Text("Error loading details")),
//         data: (detailsModel) {
//   final td.TransportDetails? item = detailsModel.transportDetails;
//   final List<td.PlanStep> steps = detailsModel.planSteps ?? [];

//   // ---------------------- 🔥 ADD THIS BLOCK ----------------------
//   String escortFullName = "";
//   String occupation = "";
//   String equipmentName = "";

//   for (var s in steps) {
//     final data = s.transportPlanStepData;

//     if (data != null) {
//       // Escort full name + occupation
//       if (data.medicalEscorts != null && data.medicalEscorts!.isNotEmpty) {
//         final firstEscort = data.medicalEscorts!.first;

//         occupation = firstEscort.occupation ?? "";

//         if (firstEscort.requestedEscorts != null &&
//             firstEscort.requestedEscorts!.isNotEmpty) {
//           final r = firstEscort.requestedEscorts!.first;
//           escortFullName =
//               "${r.firstName ?? ''} ${r.lastName ?? ''}".trim();
//         }
//       }

//       // Equipment name
//       if (data.medicalEquipment != null &&
//           data.medicalEquipment!.isNotEmpty) {
//         equipmentName = data.medicalEquipment!.first.equipmentName ?? "";
//       }

//       break; // only need first valid block
//     }
//   }
//   // ---------------------------------------------------------------

//   if (item == null) {
//     return const Center(child: Text("No details available"));
//   }

//   final escortName = "${item.firstName ?? ""} ${item.lastName ?? ""}";
//   final pickupLocation = item.pickupFrom ?? "";
//   final pickupTime = formatDateTime(item.timeStart);


//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // ---------- TOP HEADER ----------
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: h * 0.02),
//                     Text(
//                       "${t.tsCaseReference}: ${item.caseReferenceNumber ?? ""}",
//                       style: ThemeConfig.black24medium,
//                     ),
//                     SizedBox(height: h * 0.01),
//                     Text(
//                       "${t.tsTransportNumber} ${item.transportId}",
//                       style: ThemeConfig.black16light,
//                     ),
//                     SizedBox(height: h * 0.02),
//                   ],
//                 ),
//               ),

//               // ---------- BODY ----------
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Column(
//                     children: [
//                       // OVERVIEW CARD
//                       ExpandableBlueCard(
//                         title: t.tsOverview,
//                         subtitle:
//                             "${item.pickupFrom}, ${formatDateTime(item.timeStart)} → "
//                             "${item.pickupTo}, ${formatDateTime(item.timeEnd)}",
//                         expandedContent: Column(
//                           children: [
//                              travelPlanContent(
//         context,
//         item.contextualStatus ?? "",
//         escortFullName,      // NEW
//         occupation,          // NEW
//         equipmentName,       // NEW
//         pickupLocation,
//         formatDateTime(item.timeEnd),
//       ),
//       const SizedBox(height: 12),

//       // PLAN STEPS
//       ...steps.map(_buildPlanStepCard).toList(),
//                           ],
//                         ),
//                       ),

//                       SizedBox(height: h * 0.002),

//                       // MEDICAL — NON EXPAND
//                       _navCard(
//                         title: t.tsMedicalInformation,
//                         subtitle:
//                             "Step ${item.stepLevel ?? ''}, ${item.stepDefinition ?? ''}",
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   MedicalInformationPage(item: item),
//                             ),
//                           );
//                         },
//                       ),

//                       SizedBox(height: h * 0.02),

//                       // REPATRIATION — NON EXPAND
//                       _navCard(
//                         title: t.tsRepatriationInformation,
//                         subtitle: "${item.sex}, Age ${item.age}",
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   RepatriationInformationPage(item: item),
//                             ),
//                           );
//                         },
//                       ),

//                       SizedBox(height: h * 0.02),

//                       // TRAVEL PLAN + PLAN STEPS (Option A)
//                     ExpandableBlueCard(
//   title: t.tsTravelPlan,
//   subtitle: "${item.sex}, Age ${item.age}",
//   expandedContent: Column(
//     crossAxisAlignment: CrossAxisAlignment.stretch,
//     children: [
//       travelPlanContent(
//         context,
//         item.contextualStatus ?? "",
//         escortFullName,      // NEW
//         occupation,          // NEW
//         equipmentName,       // NEW
//         pickupLocation,
//         formatDateTime(item.timeEnd),
//       ),
//       const SizedBox(height: 12),

//       // PLAN STEPS
//       ...steps.map(_buildPlanStepCard).toList(),
//     ],
//   ),
// ),


//                       SizedBox(height: h * 0.04),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // ---------------- ACCEPT BUTTON ----------------
//   Widget _buildAcceptButton() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: ThemeConfig.appColor,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       height: kToolbarHeight * 0.6,
//       alignment: Alignment.center,
//       child: Text("Accept", style: ThemeConfig.white16medium),
//     );
//   }

//   // ---------------- REJECT BUTTON ----------------
//   Widget _buildRejectButton() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: ThemeConfig.appColor),
//       ),
//       height: kToolbarHeight * 0.6,
//       alignment: Alignment.center,
//       child: Text(
//         "Reject",
//         style:
//             ThemeConfig.black14medium.copyWith(color: ThemeConfig.appColor),
//       ),
//     );
//   }

//   // ---------------------------------------------------
//   // 🔥 NON-EXPANDABLE NAVIGATION CARD
//   // ---------------------------------------------------
//   Widget _navCard({
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: ThemeConfig.appColor,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(title, style: ThemeConfig.white16bold),
//                     const SizedBox(height: 4),
//                     Text(subtitle, style: ThemeConfig.white14light),
//                   ]),
//             ),
//             Icon(Icons.chevron_right, color: ThemeConfig.whiteColor),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------------------------------------------
//   // 🔥 FULL PAGE SHIMMER UI
//   // ---------------------------------------------------
//   Widget _buildShimmerPage(BuildContext context) {
//     final w = MediaQuery.of(context).size.width;
//     const h = 120.0;

//     Widget shimmerCard() => Shimmer.fromColors(
//           baseColor: Colors.grey.shade300,
//           highlightColor: Colors.grey.shade100,
//           child: Container(
//             width: w,
//             height: h,
//             margin: const EdgeInsets.only(bottom: 16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//             ),
//           ),
//         );

//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           shimmerCard(),
//           shimmerCard(),
//           shimmerCard(),
//           shimmerCard(),
//         ],
//       ),
//     );
//   }

//   // ---------------------------------------------------
//   // 🔥 PLAN STEP CARD (Option A)
//   // ---------------------------------------------------
//   Widget _buildPlanStepCard(td.PlanStep step) {
//     // Title priority: direct name → nested step name → fallback
//     final title =
//         step.transportPlanStepName ??
//             step.step?.transportPlanStepName ??
//             "Plan step";

//     // isDone: either top-level or inside nested step (if it's a bool)
//     bool? isDone = step.isDone;
//     if (isDone == null && step.step?.isDone is bool) {
//       isDone = step.step?.isDone as bool;
//     }

//     final isConfigurable = step.step?.canConfigure == true;

//     final data = step.transportPlanStepData;
//     final escorts = data?.medicalEscorts ?? [];
//     final equipments = data?.medicalEquipment ?? [];

//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top row: title + status + config
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Text(
//                   title,
//                   style: ThemeConfig.black16medium,
//                 ),
//               ),
//               if (isDone != null) _buildStatusChip(isDone),
//               if (isConfigurable) const SizedBox(width: 8),
//               if (isConfigurable)
//                 Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(999),
//                     border: Border.all(color: ThemeConfig.appColor),
//                   ),
//                   child: Text(
//                     "Configurable",
//                     style: ThemeConfig.black12light
//                         .copyWith(color: ThemeConfig.appColor),
//                   ),
//                 ),
//             ],
//           ),

//           const SizedBox(height: 8),

//           // Escorts section
//           if (escorts.isNotEmpty) ...[
//             Text("Medical Escorts",
//                 style: ThemeConfig.black14medium),
//             const SizedBox(height: 4),
//             ...escorts.map((escort) {
//               final req = escort.noOfRequiredEscorts ?? 0;
//               final rec = escort.noOfRequestedEscorts ?? 0;
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 6),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(escort.occupation ?? "",
//                         style: ThemeConfig.black14light),
//                     Text("Required: $req, Requested: $rec",
//                         style: ThemeConfig.black12light),
//                     if ((escort.requestedEscorts ?? []).isNotEmpty)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 4),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: escort.requestedEscorts!.map((e) {
//                             final name =
//                                 "${e.firstName ?? ''} ${e.lastName ?? ''}"
//                                     .trim();
//                             final status = e.transportEscortStatus ?? "";
//                             return Text(
//                               "$name - $status",
//                               style: ThemeConfig.black12light,
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                   ],
//                 ),
//               );
//             }).toList(),
//           ],

//           // Equipment section
//           if (equipments.isNotEmpty) ...[
//             const SizedBox(height: 6),
//             Text("Medical Equipment", style: ThemeConfig.black14medium),
//             const SizedBox(height: 4),
//             Wrap(
//               spacing: 6,
//               runSpacing: 4,
//               children: equipments
//                   .map((e) => Chip(
//                         label: Text(e.equipmentName ?? ""),
//                         backgroundColor: Colors.grey.shade100,
//                       ))
//                   .toList(),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusChip(bool isDone) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: isDone ? Colors.green.shade50 : Colors.orange.shade50,
//         borderRadius: BorderRadius.circular(999),
//       ),
//       child: Text(
//         isDone ? "Completed" : "Pending",
//         style: TextStyle(
//           fontSize: 11,
//           fontWeight: FontWeight.w500,
//           color: isDone ? Colors.green : Colors.orange,
//         ),
//       ),
//     );
//   }
// }

// // =====================================================================
// //      MEDICAL INFORMATION PAGE
// // =====================================================================

// class MedicalInformationPage extends StatelessWidget {
//   final td.TransportDetails item;

//   const MedicalInformationPage({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context)!;

//     return Scaffold(
//       backgroundColor: ThemeConfig.whiteColor,
//       appBar: AppBar(
//         backgroundColor: ThemeConfig.whiteColor,
//         title: Text(t.tsMedicalInformation),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(height: 1, color: Colors.grey.shade300),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
//         child: Column(
//           children: [
//             ExpandableBlueCard(
//               title: t.tsMedicalInformation,
//               subtitle:
//                   "Step ${item.stepLevel ?? ''}, ${item.stepDefinition ?? ''}",
//               expandedContent: Column(
//                 children: [
//                   // travelPlanContent(
//                   //   context,
//                   //   item.contextualStatus ?? "",
//                   //   "${item.firstName ?? ''} ${item.lastName ?? ''}",
//                   //   item.pickupFrom ?? "",
//                   //   "",
//                   // )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =====================================================================
// //      REPATRIATION INFORMATION PAGE
// // =====================================================================

// class RepatriationInformationPage extends StatelessWidget {
//   final td.TransportDetails item;

//   const RepatriationInformationPage({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context)!;

//     return Scaffold(
//       backgroundColor: ThemeConfig.whiteColor,
//       appBar: AppBar(
//         backgroundColor: ThemeConfig.whiteColor,
//         title: Text(t.tsRepatriationInformation),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(height: 1, color: Colors.grey.shade300),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
//         child: Column(
//           children: [
//             ExpandableBlueCard(
//               title: t.tsRepatriationInformation,
//               subtitle: "${item.sex}, Age ${item.age}",
//               expandedContent: Column(
//                 children: [
//                   // travelPlanContent(
//                   //   context,
//                   //   item.contextualStatus ?? "",
//                   //   "${item.firstName ?? ''} ${item.lastName ?? ''}",
//                   //   item.pickupFrom ?? "",
//                   //   "",
//                   // )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // To parse this JSON data, do
// //
// //     final transportDetailsModel = transportDetailsModelFromJson(jsonString);

// import 'dart:convert';

// TransportDetailsModel transportDetailsModelFromJson(String str) => TransportDetailsModel.fromJson(json.decode(str));

// String transportDetailsModelToJson(TransportDetailsModel data) => json.encode(data.toJson());

// class TransportDetailsModel {
//     TransportDetails? transportDetails;
//     List<PlanStep>? planSteps;

//     TransportDetailsModel({
//         this.transportDetails,
//         this.planSteps,
//     });

//     factory TransportDetailsModel.fromJson(Map<String, dynamic> json) => TransportDetailsModel(
//         transportDetails: json["transportDetails"] == null ? null : TransportDetails.fromJson(json["transportDetails"]),
//         planSteps: json["planSteps"] == null ? [] : List<PlanStep>.from(json["planSteps"]!.map((x) => PlanStep.fromJson(x))),
//     );

//     Map<String, dynamic> toJson() => {
//         "transportDetails": transportDetails?.toJson(),
//         "planSteps": planSteps == null ? [] : List<dynamic>.from(planSteps!.map((x) => x.toJson())),
//     };
// }

// class PlanStep {
//     String? transportPlanStepName;
//     bool? isDone;
//     TransportPlanStepData? transportPlanStepData;
//     Step? step;

//     PlanStep({
//         this.transportPlanStepName,
//         this.isDone,
//         this.transportPlanStepData,
//         this.step,
//     });

//     factory PlanStep.fromJson(Map<String, dynamic> json) {
//   // Fix transportPlanStepData (sometimes list instead of map)
//   dynamic data = json["transportPlanStepData"];
//   if (data is List) data = null;

//   // Fix step (sometimes list instead of map)
//   dynamic stepRaw = json["step"];
//   if (stepRaw is List) stepRaw = null;

//   return PlanStep(
//     transportPlanStepName: json["transportPlanStepName"],
//     isDone: json["isDone"],
//     transportPlanStepData:
//         (data is Map<String, dynamic>) ? TransportPlanStepData.fromJson(data) : null,
//     step: (stepRaw is Map<String, dynamic>) ? Step.fromJson(stepRaw) : null,
//   );
// }


//     Map<String, dynamic> toJson() => {
//         "transportPlanStepName": transportPlanStepName,
//         "isDone": isDone,
//         "transportPlanStepData": transportPlanStepData?.toJson(),
//         "step": step?.toJson(),
//     };
// }

// class Step {
//     bool? canConfigure;
//     String? thingId;
//     String? transportPlanStepName;
//     String? transportPlanStepTypeThingId;
//     dynamic isDone;
//     dynamic isInProgress;
//     dynamic statusName;
//     dynamic transportPlanStepData;
//     dynamic newNotifications;
//     dynamic messageNotifications;

//     Step({
//         this.canConfigure,
//         this.thingId,
//         this.transportPlanStepName,
//         this.transportPlanStepTypeThingId,
//         this.isDone,
//         this.isInProgress,
//         this.statusName,
//         this.transportPlanStepData,
//         this.newNotifications,
//         this.messageNotifications,
//     });

//     factory Step.fromJson(Map<String, dynamic> json) => Step(
//         canConfigure: json["canConfigure"],
//         thingId: json["thingId"],
//         transportPlanStepName: json["transportPlanStepName"],
//         transportPlanStepTypeThingId: json["transportPlanStepType_ThingId"],
//         isDone: json["isDone"],
//         isInProgress: json["isInProgress"],
//         statusName: json["statusName"],
//         transportPlanStepData: json["transportPlanStepData"],
//         newNotifications: json["newNotifications"],
//         messageNotifications: json["messageNotifications"],
//     );

//     Map<String, dynamic> toJson() => {
//         "canConfigure": canConfigure,
//         "thingId": thingId,
//         "transportPlanStepName": transportPlanStepName,
//         "transportPlanStepType_ThingId": transportPlanStepTypeThingId,
//         "isDone": isDone,
//         "isInProgress": isInProgress,
//         "statusName": statusName,
//         "transportPlanStepData": transportPlanStepData,
//         "newNotifications": newNotifications,
//         "messageNotifications": messageNotifications,
//     };
// }

// class TransportPlanStepData {
//     List<MedicalEscort>? medicalEscorts;
//     List<MedicalEquipment>? medicalEquipment;

//     TransportPlanStepData({
//         this.medicalEscorts,
//         this.medicalEquipment,
//     });

//     factory TransportPlanStepData.fromJson(Map<String, dynamic> json) =>
//     TransportPlanStepData(
//       medicalEscorts: (json["medicalEscorts"] is List)
//           ? List<MedicalEscort>.from(
//               json["medicalEscorts"].map((x) => MedicalEscort.fromJson(x)))
//           : [],
//       medicalEquipment: (json["medicalEquipment"] is List)
//           ? List<MedicalEquipment>.from(
//               json["medicalEquipment"].map((x) => MedicalEquipment.fromJson(x)))
//           : [],
//     );


//     Map<String, dynamic> toJson() => {
//         "medicalEscorts": medicalEscorts == null ? [] : List<dynamic>.from(medicalEscorts!.map((x) => x.toJson())),
//         "medicalEquipment": medicalEquipment == null ? [] : List<dynamic>.from(medicalEquipment!.map((x) => x.toJson())),
//     };
// }

// class MedicalEquipment {
//     String? equipmentName;

//     MedicalEquipment({
//         this.equipmentName,
//     });

//     factory MedicalEquipment.fromJson(Map<String, dynamic> json) => MedicalEquipment(
//         equipmentName: json["equipmentName"],
//     );

//     Map<String, dynamic> toJson() => {
//         "equipmentName": equipmentName,
//     };
// }

// class MedicalEscort {
//     String? occupation;
//     List<RequestedEscort>? requestedEscorts;
//     int? noOfRequiredEscorts;
//     int? noOfRequestedEscorts;

//     MedicalEscort({
//         this.occupation,
//         this.requestedEscorts,
//         this.noOfRequiredEscorts,
//         this.noOfRequestedEscorts,
//     });

//     factory MedicalEscort.fromJson(Map<String, dynamic> json) => MedicalEscort(
//         occupation: json["occupation"],
//         requestedEscorts: json["requestedEscorts"] == null ? [] : List<RequestedEscort>.from(json["requestedEscorts"]!.map((x) => RequestedEscort.fromJson(x))),
//         noOfRequiredEscorts: json["noOfRequiredEscorts"],
//         noOfRequestedEscorts: json["noOfRequestedEscorts"],
//     );

//     Map<String, dynamic> toJson() => {
//         "occupation": occupation,
//         "requestedEscorts": requestedEscorts == null ? [] : List<dynamic>.from(requestedEscorts!.map((x) => x.toJson())),
//         "noOfRequiredEscorts": noOfRequiredEscorts,
//         "noOfRequestedEscorts": noOfRequestedEscorts,
//     };
// }

// class RequestedEscort {
//     String? firstName;
//     String? lastName;
//     dynamic acceptedOn;
//     String? transportEscortStatus;

//     RequestedEscort({
//         this.firstName,
//         this.lastName,
//         this.acceptedOn,
//         this.transportEscortStatus,
//     });

//     factory RequestedEscort.fromJson(Map<String, dynamic> json) => RequestedEscort(
//         firstName: json["firstName"],
//         lastName: json["lastName"],
//         acceptedOn: json["acceptedOn"],
//         transportEscortStatus: json["transportEscortStatus"],
//     );

//     Map<String, dynamic> toJson() => {
//         "firstName": firstName,
//         "lastName": lastName,
//         "acceptedOn": acceptedOn,
//         "transportEscortStatus": transportEscortStatus,
//     };
// }

// class TransportDetails {
//     String? transportId;
//     String? caseReferenceNumber;
//     int? age;
//     String? transportStatusName;
//     String? timeWindow;
//     int? height;
//     int? weight;
//     String? firstName;
//     String? lastName;
//     String? contactEmail;
//     String? contactPhone;
//     String? contextualStatus;
//     String? stepDefinition;
//     String? pickupFrom;
//     String? pickupTo;
//     dynamic passportNumber;
//     dynamic passportIssueDate;
//     dynamic passportExpiryDate;
//     bool? isTravelerVip;
//     bool? familyNeedsRepatriation;
//     dynamic pickupInstitutionContactName;
//     dynamic pickupInstitutionContactPhone;
//     dynamic deliveryInstitutionContactName;
//     dynamic deliveryInstitutionContactPhone;
//     bool? didPatientReceiveSurgery;
//     dynamic surgeryDescription;
//     bool? isPatientCoTransportable;
//     dynamic patientIdNumber;
//     dynamic noOfCheckedLuggage1;
//     dynamic noOfCheckedLuggage2;
//     dynamic relevantMedicalHistory;
//     bool? useImperialUnits;
//     dynamic heightFeetImperial;
//     dynamic weightImperial;
//     dynamic heightInchesImperial;
//     dynamic fitToFlyDate;
//     dynamic tailNumber;
//     List<Note>? notes;
//     dynamic icd10Classification;
//     String? stepLevel;
//     String? sex;
//     String? alarmCenter;
//     dynamic passportCountry;
//     dynamic patientSeverity;
//     String? pickupCity;
//     String? deliveryCity;
//     String? pickupInstitution;
//     String? deliveryInstitution;
//     DateTime? timeEnd;
//     DateTime? timeStart;

//     TransportDetails({
//         this.transportId,
//         this.caseReferenceNumber,
//         this.age,
//         this.transportStatusName,
//         this.timeWindow,
//         this.height,
//         this.weight,
//         this.firstName,
//         this.lastName,
//         this.contactEmail,
//         this.contactPhone,
//         this.contextualStatus,
//         this.stepDefinition,
//         this.pickupFrom,
//         this.pickupTo,
//         this.passportNumber,
//         this.passportIssueDate,
//         this.passportExpiryDate,
//         this.isTravelerVip,
//         this.familyNeedsRepatriation,
//         this.pickupInstitutionContactName,
//         this.pickupInstitutionContactPhone,
//         this.deliveryInstitutionContactName,
//         this.deliveryInstitutionContactPhone,
//         this.didPatientReceiveSurgery,
//         this.surgeryDescription,
//         this.isPatientCoTransportable,
//         this.patientIdNumber,
//         this.noOfCheckedLuggage1,
//         this.noOfCheckedLuggage2,
//         this.relevantMedicalHistory,
//         this.useImperialUnits,
//         this.heightFeetImperial,
//         this.weightImperial,
//         this.heightInchesImperial,
//         this.fitToFlyDate,
//         this.tailNumber,
//         this.notes,
//         this.icd10Classification,
//         this.stepLevel,
//         this.sex,
//         this.alarmCenter,
//         this.passportCountry,
//         this.patientSeverity,
//         this.pickupCity,
//         this.deliveryCity,
//         this.pickupInstitution,
//         this.deliveryInstitution,
//         this.timeEnd,
//         this.timeStart,
//     });

//     factory TransportDetails.fromJson(Map<String, dynamic> json) => TransportDetails(
//         transportId: json["transportId"],
//         caseReferenceNumber: json["caseReferenceNumber"],
//         age: json["age"],
//         transportStatusName: json["transportStatusName"],
//         timeWindow: json["timeWindow"],
//         height: json["height"],
//         weight: json["weight"],
//         firstName: json["firstName"],
//         lastName: json["lastName"],
//         contactEmail: json["contactEmail"],
//         contactPhone: json["contactPhone"],
//         contextualStatus: json["contextualStatus"],
//         stepDefinition: json["stepDefinition"],
//         pickupFrom: json["pickupFrom"],
//         pickupTo: json["pickupTo"],
//         passportNumber: json["passportNumber"],
//         passportIssueDate: json["passportIssueDate"],
//         passportExpiryDate: json["passportExpiryDate"],
//         isTravelerVip: json["isTravelerVip"],
//         familyNeedsRepatriation: json["familyNeedsRepatriation"],
//         pickupInstitutionContactName: json["pickupInstitutionContactName"],
//         pickupInstitutionContactPhone: json["pickupInstitutionContactPhone"],
//         deliveryInstitutionContactName: json["deliveryInstitutionContactName"],
//         deliveryInstitutionContactPhone: json["deliveryInstitutionContactPhone"],
//         didPatientReceiveSurgery: json["didPatientReceiveSurgery"],
//         surgeryDescription: json["surgeryDescription"],
//         isPatientCoTransportable: json["isPatientCoTransportable"],
//         patientIdNumber: json["patientIdNumber"],
//         noOfCheckedLuggage1: json["noOfCheckedLuggage1"],
//         noOfCheckedLuggage2: json["noOfCheckedLuggage2"],
//         relevantMedicalHistory: json["relevantMedicalHistory"],
//         useImperialUnits: json["useImperialUnits"],
//         heightFeetImperial: json["heightFeetImperial"],
//         weightImperial: json["weightImperial"],
//         heightInchesImperial: json["heightInchesImperial"],
//         fitToFlyDate: json["fitToFlyDate"],
//         tailNumber: json["tailNumber"],
//         notes: json["notes"] == null ? [] : List<Note>.from(json["notes"]!.map((x) => Note.fromJson(x))),
//         icd10Classification: json["icd10Classification"],
//         stepLevel: json["stepLevel"],
//         sex: json["sex"],
//         alarmCenter: json["alarmCenter"],
//         passportCountry: json["passportCountry"],
//         patientSeverity: json["patientSeverity"],
//         pickupCity: json["pickupCity"],
//         deliveryCity: json["deliveryCity"],
//         pickupInstitution: json["pickupInstitution"],
//         deliveryInstitution: json["deliveryInstitution"],
//         timeEnd: json["timeEnd"] == null ? null : DateTime.parse(json["timeEnd"]),
//         timeStart: json["timeStart"] == null ? null : DateTime.parse(json["timeStart"]),
//     );

//     Map<String, dynamic> toJson() => {
//         "transportId": transportId,
//         "caseReferenceNumber": caseReferenceNumber,
//         "age": age,
//         "transportStatusName": transportStatusName,
//         "timeWindow": timeWindow,
//         "height": height,
//         "weight": weight,
//         "firstName": firstName,
//         "lastName": lastName,
//         "contactEmail": contactEmail,
//         "contactPhone": contactPhone,
//         "contextualStatus": contextualStatus,
//         "stepDefinition": stepDefinition,
//         "pickupFrom": pickupFrom,
//         "pickupTo": pickupTo,
//         "passportNumber": passportNumber,
//         "passportIssueDate": passportIssueDate,
//         "passportExpiryDate": passportExpiryDate,
//         "isTravelerVip": isTravelerVip,
//         "familyNeedsRepatriation": familyNeedsRepatriation,
//         "pickupInstitutionContactName": pickupInstitutionContactName,
//         "pickupInstitutionContactPhone": pickupInstitutionContactPhone,
//         "deliveryInstitutionContactName": deliveryInstitutionContactName,
//         "deliveryInstitutionContactPhone": deliveryInstitutionContactPhone,
//         "didPatientReceiveSurgery": didPatientReceiveSurgery,
//         "surgeryDescription": surgeryDescription,
//         "isPatientCoTransportable": isPatientCoTransportable,
//         "patientIdNumber": patientIdNumber,
//         "noOfCheckedLuggage1": noOfCheckedLuggage1,
//         "noOfCheckedLuggage2": noOfCheckedLuggage2,
//         "relevantMedicalHistory": relevantMedicalHistory,
//         "useImperialUnits": useImperialUnits,
//         "heightFeetImperial": heightFeetImperial,
//         "weightImperial": weightImperial,
//         "heightInchesImperial": heightInchesImperial,
//         "fitToFlyDate": fitToFlyDate,
//         "tailNumber": tailNumber,
//         "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x.toJson())),
//         "icd10Classification": icd10Classification,
//         "stepLevel": stepLevel,
//         "sex": sex,
//         "alarmCenter": alarmCenter,
//         "passportCountry": passportCountry,
//         "patientSeverity": patientSeverity,
//         "pickupCity": pickupCity,
//         "deliveryCity": deliveryCity,
//         "pickupInstitution": pickupInstitution,
//         "deliveryInstitution": deliveryInstitution,
//         "timeEnd": timeEnd?.toIso8601String(),
//         "timeStart": timeStart?.toIso8601String(),
//     };
// }

// class Note {
//     dynamic attachmentId;
//     String? note;
//     DateTime? createdOn;
//     String? createdBy;
//     String? profileImageThingId;

//     Note({
//         this.attachmentId,
//         this.note,
//         this.createdOn,
//         this.createdBy,
//         this.profileImageThingId,
//     });

//     factory Note.fromJson(Map<String, dynamic> json) => Note(
//         attachmentId: json["attachmentId"],
//         note: json["note"],
//         createdOn: json["createdOn"] == null ? null : DateTime.parse(json["createdOn"]),
//         createdBy: json["createdBy"],
//         profileImageThingId: json["profileImage_ThingId"],
//     );

//     Map<String, dynamic> toJson() => {
//         "attachmentId": attachmentId,
//         "note": note,
//         "createdOn": createdOn?.toIso8601String(),
//         "createdBy": createdBy,
//         "profileImage_ThingId": profileImageThingId,
//     };
// }




// Widget travelPlanContent(
//   BuildContext context,
//   String tsInProgress,
//   String escortName,
//   String occupation,
//   String equipmentName,
//   String pickupdate,
//   String pickuptime,
// ) {
//   final t = AppLocalizations.of(context)!;
//   final h = MediaQuery.of(context).size.height;

//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Row(
//         children: [
//           Text(t.tsMissionTimeline, style: ThemeConfig.black16medium),
//           SizedBox(width: h * 0.01),

//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//             decoration: BoxDecoration(
//               color: const Color(0xFFE3F9EC),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               tsInProgress,
//               style: const TextStyle(
//                 color: Color(0xFF1FA65C),
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),

//           const Spacer(),

//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: ThemeConfig.appColor),
//             ),
//             child: Text(
//               t.tsUpdate,
//               style: TextStyle(color: ThemeConfig.appColor),
//             ),
//           ),
//         ],
//       ),

//       SizedBox(height: h * 0.02),

//       // ESCORT SECTION
//       Row(
//         children: [
//           Icon(Icons.check_box_outlined, color: Colors.green, size: 22),
//           SizedBox(width: h * 0.01),
//           Text(t.tsEscort, style: ThemeConfig.black16bold),
//         ],
//       ),

//       SizedBox(height: h * 0.02),

//       // Escort Name
//       Row(
//         children: [
//           Icon(Icons.person_outline, size: 22),
//           SizedBox(width: h * 0.01),
//           Text(escortName.isNotEmpty ? escortName : "-", style: ThemeConfig.black16light),
//         ],
//       ),

//       SizedBox(height: h * 0.01),

//       // Occupation
//       Row(
//         children: [
//           Icon(Icons.badge_outlined, size: 22),
//           SizedBox(width: h * 0.01),
//           Text(occupation.isNotEmpty ? occupation : "-", style: ThemeConfig.black16light),
//         ],
//       ),

//       SizedBox(height: h * 0.01),

//       // Equipment Name
//       Row(
//         children: [
//           Icon(Icons.medical_services_outlined, size: 22),
//           SizedBox(width: h * 0.01),
//           Text(equipmentName.isNotEmpty ? equipmentName : "-", style: ThemeConfig.black16light),
//         ],
//       ),

//       SizedBox(height: h * 0.02),
//       Divider(color: Colors.grey[300]),
//       SizedBox(height: h * 0.02),

//       // FLIGHT PART
//       Row(
//         children: [
//           Icon(Icons.check_box_outlined, color: Colors.green, size: 22),
//           SizedBox(width: h * 0.01),
//           Text(t.tsEscortFlight, style: ThemeConfig.black16bold),
//         ],
//       ),

//       SizedBox(height: h * 0.02),

//       Row(
//         children: [
//           Icon(Icons.flight_outlined, size: 22),
//           SizedBox(width: 8),
//           Text(pickupdate, style: ThemeConfig.black16light),
//           SizedBox(width: 12),
//           Text(pickuptime, style: ThemeConfig.black16light),
//         ],
//       ),

//       SizedBox(height: 12),

//       Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: ThemeConfig.appColor),
//         ),
//         child: Text(
//           t.tsViewDetails,
//           style: TextStyle(color: ThemeConfig.appColor),
//         ),
//       ),
//     ],
//   );
// }


// Widget sectionRow(IconData icon, String text, {bool iconOnly = false}) {
//   return Row(
//     children: [
//       Icon(icon, size: 22, color: Colors. black87),
//       if (!iconOnly) ...[
//         const SizedBox(width: 8),
//         Text(text, style: ThemeConfig.black16light),
//       ],
//     ],
//   );
// }