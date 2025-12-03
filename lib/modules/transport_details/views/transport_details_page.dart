import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/models/transport_details_model.dart';
import 'package:medcub/models/transport_model.dart';
import 'package:medcub/modules/home/view/TransportFullScreen.dart';
import 'package:medcub/modules/transport_details/data/transport_details_provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class TransportDetailsPage extends ConsumerStatefulWidget {
  final StreamChatClient client;
  final Transportmodel transport;

  const TransportDetailsPage({
    super.key,
    required this.client,
    required this.transport,
  });

  @override
  ConsumerState<TransportDetailsPage> createState() => _TransportDetailsState();
}

class _TransportDetailsState extends ConsumerState<TransportDetailsPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(transportDetailsProvider.notifier)
          .load(widget.transport.transportId.toString());
    });
  }

  String formatDateTime(DateTime? dt) {
    if (dt == null) return "";
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? "PM" : "AM";

    return "${dt.day.toString().padLeft(2, '0')} "
        "${_month(dt.month)} "
        "${dt.year} • $hour:$minute $period";
  }

  String _month(int m) {
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return months[m - 1];
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    final detailsState = ref.watch(transportDetailsProvider);

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        elevation: 0,
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildAcceptButton(),
            const SizedBox(width: 12),
            _buildRejectButton(),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade300),
        ),
      ),

      body: detailsState.when(
        
        // ---------------- FULL PAGE SHIMMER HERE ----------------
        loading: () => _buildShimmerPage(context),

        error: (_, __) =>
          const Center(child: Text("Error loading details")),

        data: (details) {
          final item = details.transportDetails!;

          final escortName = "${item.firstName ?? ""} ${item.lastName ?? ""}";
          final pickupLocation = item.pickupFrom ?? "";
          final pickupTime = formatDateTime(item.timeStart);
          List<String> escortsList = [];
List<String> equipmentList = [];

for (var step in details.planSteps ?? []) {
  final data = step.transportPlanStepData;
  if (data == null) continue;

  // ✅ MEDICAL ESCORTS LIST
  if (data.medicalEscorts != null) {
    for (var escort in data.medicalEscorts!) {
      String escortName = "";
      if (escort.requestedEscorts != null && escort.requestedEscorts!.isNotEmpty) {
        final e = escort.requestedEscorts!.first;
        escortName = "${e.firstName ?? ''} ${e.lastName ?? ''}".trim();
      }

      final occ = escort.occupation ?? "";
      if (escortName.isNotEmpty) {
        escortsList.add("$escortName($occ)");
      } else {
        escortsList.add(occ); // fallback if only occupation exists
      }
    }
  }

  // ✅ MEDICAL EQUIPMENT LIST
  if (data.medicalEquipment != null) {
    for (var eq in data.medicalEquipment!) {
      equipmentList.add(eq.equipmentName ?? "Equipment");
    }
  }
}




          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // ---------- TOP HEADER ----------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: h * 0.02),
                    Text("${t.tsCaseReference}: ${item.caseReferenceNumber ?? ""}",
                        style: ThemeConfig.black24medium),
                    SizedBox(height: h * 0.01),
                    Text("${t.tsTransportNumber} ${item.transportId}",
                        style: ThemeConfig.black16light),
                    SizedBox(height: h * 0.02),
                  ],
                ),
              ),

              // ---------- BODY ----------
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(children: [

                    // OVERVIEW CARD
                    ExpandableBlueCard(
                      title: t.tsOverview,
                      subtitle:
                      "${item.pickupFrom}, ${formatDateTime(item.timeStart)} → "
                        "${item.pickupTo}, ${formatDateTime(item.timeEnd)}",
                      expandedContent: Column(
                        children: [
                       travelPlanContent(
  context,
  item.contextualStatus ?? "",
  escortsList.join(),  // Full list formatted
  pickupLocation,
  pickupTime,
  equipmentList.join(", "), // All equipment
),


                        ],
                      ),
                    ),

                    SizedBox(height: h * 0.002),

                    // MEDICAL — NON EXPAND
                    _navCard(
                      title: t.tsMedicalInformation,
                      subtitle: "Step ${item.stepLevel}, ${item.stepDefinition}",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MedicalInformationPage(item: item),
                            // builder: (_) => MedicalInformationPage(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: h * 0.02),

                    // REPATRIATION — NON EXPAND
                    _navCard(
                      title: t.tsRepatriationInformation,
                      subtitle: "${item.sex}, Age ${item.age}",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                              RepatriationInformationPage(item: item), 
                              // RepatriationInformationPage(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: h * 0.02),

                    // TRAVEL PLAN
                    ExpandableBlueCard(
                      title: t.tsTravelPlan,
                      subtitle: "${item.sex}, Age ${item.age}",
                      expandedContent: Column(
                        children: [
                      travelPlanContent(
  context,
  item.contextualStatus ?? "",
  escortsList.join(", "),  // Full list formatted
  pickupLocation,
  pickupTime,
  equipmentList.join(", "), // All equipment
),


                        ],
                      ),
                    ),

                    SizedBox(height: h * 0.04),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---------------- ACCEPT BUTTON ----------------
  Widget _buildAcceptButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: ThemeConfig.appColor,
        borderRadius: BorderRadius.circular(12),
      ),
      height: kToolbarHeight * 0.6,
      alignment: Alignment.center,
      child: Text("Accept", style: ThemeConfig.white16medium),
    );
  }

  // ---------------- REJECT BUTTON ----------------
  Widget _buildRejectButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ThemeConfig.appColor),
      ),
      height: kToolbarHeight * 0.6,
      alignment: Alignment.center,
      child: Text(
        "Reject",
        style: ThemeConfig.black14medium.copyWith(color: ThemeConfig.appColor),
      ),
    );
  }

  // ---------------------------------------------------
  // 🔥 NON-EXPANDABLE NAVIGATION CARD
  // ---------------------------------------------------
  Widget _navCard({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ThemeConfig.appColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: ThemeConfig.white16bold),
                    SizedBox(height: 4),
                    Text(subtitle, style: ThemeConfig.white14light),
                  ]),
            ),
            Icon(Icons.chevron_right, color: ThemeConfig.whiteColor),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------
  // 🔥 FULL PAGE SHIMMER UI
  // ---------------------------------------------------
  Widget _buildShimmerPage(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = 120.0;

    Widget shimmerCard() => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: w,
            height: h,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          shimmerCard(),
          shimmerCard(),
          shimmerCard(),
          shimmerCard(),
        ],
      ),
    );
  }
}


// =====================================================================
//      MEDICAL INFORMATION PAGE
// =====================================================================

class MedicalInformationPage extends StatefulWidget {
  final TransportDetails item;

  const MedicalInformationPage({super.key, required this.item});

  @override
  State<MedicalInformationPage> createState() => _MedicalInformationPageState();
}

class _MedicalInformationPageState extends State<MedicalInformationPage> {
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        title: Text(t.tsMedicalInformation),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade300),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
        child: Column(
          children: [
            ExpandableBlueCard(
              title: t.tsMedicalInformation,
              subtitle: "Step ${widget.item.stepLevel}, ${widget.item.stepDefinition}",
              expandedContent: Column(
                children: [
                  travelPlanContent(
                    context,
                    widget.item.contextualStatus ?? "",
                    "${widget.item.firstName ?? ''} ${widget.item.lastName ?? ''}",
                    widget.item.pickupFrom ?? "",
                    "",
                    "", // equipment param required
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// =====================================================================
//      REPATRIATION INFORMATION PAGE
// =====================================================================

class RepatriationInformationPage extends StatefulWidget {
  final TransportDetails item;

  const RepatriationInformationPage({super.key, required this.item});

  @override
  State<RepatriationInformationPage> createState() => _RepatriationInformationPageState();
}

class _RepatriationInformationPageState extends State<RepatriationInformationPage> {
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        title: Text(t.tsRepatriationInformation),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade300),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
        child: Column(
          children: [
            ExpandableBlueCard(
              title: t.tsRepatriationInformation,
              subtitle: "${widget.item.sex}, Age ${widget.item.age}",
              expandedContent: Column(
                children: [
                  travelPlanContent(
                    context,
                    widget.item.contextualStatus ?? "",
                    "${widget.item.firstName ?? ''} ${widget.item.lastName ?? ''}",
                    widget.item.pickupFrom ?? "",
                    "",
                    "", // equipment param required
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
