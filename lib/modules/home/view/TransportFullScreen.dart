import 'package:flutter/material.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/profile/views/profile_view.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class TransportScreen extends StatelessWidget {
  final StreamChatClient client;
  const TransportScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,

      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
         surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfileView(client: client)),
                );
              },
              child: Container(
                height: h * 0.05,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Text("John Connor", style: ThemeConfig.black14large),
                      const SizedBox(width: 8),
                      CircleAvatar(
                        radius: h * 0.015,
                        backgroundImage: AssetImage(Images.profileimage),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.tsCaseReference, style: ThemeConfig.black24medium),
            SizedBox(height: h * 0.01),
            Text(t.tsTransportNumber, style: ThemeConfig.black16light),
            SizedBox(height: h * 0.03),

            // ExpandableBlueCard(
            //   title: t.tsOverview,
            //   subtitle: "Stockholm, SE, 15 Oct to 17 Oct",
            //   expandedContent: Column(children: [travelPlanContent(context  , t.tsInProgress)]),
            // ),

            // ExpandableBlueCard(
            //   title: t.tsMedicalInformation,
            //   subtitle: "Step 1b – Airline, Stretcher",
            //   expandedContent: Column(children: [travelPlanContent(context, t.tsInProgress)]),
            // ),

            // ExpandableBlueCard(
            //   title: t.tsRepatriationInformation,
            //   subtitle: "Traveled Alone, 1",
            //   expandedContent: Column(children: [travelPlanContent(context, t.tsInProgress)]),
            // ),

            // ExpandableBlueCard(
            //   title: t.tsTravelPlan,
            //   subtitle: "Traveled Alone, 1",
            //   expandedContent: Column(children: [travelPlanContent(context, t.tsInProgress)]),
            // ),
            SizedBox(height: h * 0.04),
          ],
        ),
      ),
    );
  }
}

Widget travelPlanContent(
  BuildContext context,
  String tsInProgress,
  String? tsEscortName,
  String? pickupdate,
  String? pickuptime,
  String? tsPortableOxygen
) {
  final t = AppLocalizations.of(context)!;
  final h = MediaQuery.of(context).size.height;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Text(t.tsMissionTimeline, style: ThemeConfig.black16medium),
          SizedBox(width: h * 0.01),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Color(0xFFE3F9EC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
             tsInProgress,
              style: const TextStyle(
                color: Color(0xFF1FA65C),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child:  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ThemeConfig.appColor),
                    ),
                    child: Text(
                      t.tsUpdate,
                      style: TextStyle(color: ThemeConfig.appColor),
                    ),
                  ),
            ),
          ),
        ],
      ),

      Text(t.tsEscortFlying, style: ThemeConfig.primary12bold),
      SizedBox(height: h * 0.04),

      Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFFDADADA)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              // sectionRow(Icons.check_box_outlined, t.tsEscort),
              Row(
                children: [
                  Icon(Icons.check_box_outlined, color: Colors.green, size: 22,),
                  SizedBox(width: h * 0.01),
                  Text(t.tsEscort, style: ThemeConfig.black16bold),
                ],
              ),

              SizedBox(height: h * 0.02),
              Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Icon(Icons.person_outline, color: ThemeConfig.blackColor, size: 22),
    SizedBox(width: 6),
    Expanded(
      child: Text(
        tsEscortName ?? "",
        style: ThemeConfig.black14light,
        softWrap: true,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  ],
),
SizedBox(height: h * 0.009),
Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Icon(Icons.medical_services_outlined, color: ThemeConfig.blackColor, size: 22),
    SizedBox(width: 6),
    Expanded(
      child: Text(
        tsPortableOxygen ?? "",
        style: ThemeConfig.black14light,
        softWrap: true,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  ],
),

              // sectionRow(Icons.person_outline, t.tsEscortName),
              // sectionRow(Icons.medical_services_outlined, t.tsPortableOxygen),

              SizedBox(height: h * 0.02),
              Divider(color: Colors.grey[300]),
              SizedBox(height: h * 0.02),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // sectionRow(Icons.check_box_outlined, t.tsEscortFlight),
                  Row(
                    children: [
                      Icon(Icons.check_box_outlined, color: Colors.green, size: 22,),
                      SizedBox(width: h * 0.01),
                      Text(t.tsEscortFlight, style: ThemeConfig.black16bold),
                    ],
                  ),
                  SizedBox(height: h * 0.02),
                  Row(
                    children: [
                      Icon( Icons.flight_outlined, color: ThemeConfig.blackColor, size: 22,),
                      SizedBox(width: h * 0.01),
                      sectionRow(Icons.calendar_today_outlined, pickupdate??""),
                      SizedBox(width: h * 0.01),
                      sectionRow(Icons.access_time_outlined, pickuptime??""),
                      const Spacer(),
                    ],
                  ),
                  SizedBox(height: h * 0.02),
                   Row(
                    children: [
                      Icon( Icons.flight_outlined, color: ThemeConfig.blackColor, size: 22,),
                      SizedBox(width: h * 0.01),
                      sectionRow(Icons.calendar_today_outlined, ""),
                      SizedBox(width: h * 0.01),
                      sectionRow(Icons.access_time_outlined, ""),
                      const Spacer(),
                    ],
                  ),
                  SizedBox(height: h * 0.02),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ThemeConfig.appColor),
                    ),
                    child: Text(
                      t.tsViewDetails,
                      style: TextStyle(color: ThemeConfig.appColor),
                    ),
                  ),
                ],
              ),
              SizedBox(height: h * 0.02),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget sectionRow(IconData icon, String text, {bool iconOnly = false}) {
  return Row(
    children: [
      Icon(icon, size: 22, color: Colors. black87),
      if (!iconOnly) ...[
        const SizedBox(width: 8),
        Text(text, style: ThemeConfig.black14light),
      ],
    ],
  );
}

//////////////////////////////////////////////////////////////////////
//                 UPDATED EXPANDABLE BLUE CARD (NO ANIMATION)     //
//////////////////////////////////////////////////////////////////////

class ExpandableBlueCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final Widget? expandedContent;

  const ExpandableBlueCard({
    super.key,
    required this.title,
    required this.subtitle,
     this.expandedContent,
  });

  @override
  State<ExpandableBlueCard> createState() => _ExpandableBlueCardState();
}

class _ExpandableBlueCardState extends State<ExpandableBlueCard> {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: h * 0.02),
      decoration: BoxDecoration(
        color: ThemeConfig.appColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => isOpen = !isOpen),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.title, style: ThemeConfig.white16bold),
                        SizedBox(height: h * 0.01),
                        Text(widget.subtitle, style: ThemeConfig.white14light),
                      ],
                    ),
                  ),

                  Icon(
                    isOpen ? Icons.expand_less : Icons.expand_more,
                    size: 32,
                    color: ThemeConfig.whiteColor,
                  ),
                ],
              ),
            ),
          ),

          if (isOpen)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Color(0xFFF7F9FB),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: widget.expandedContent,
            ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////////
//                 UPDATED EXPANDABLE WHITE CARD (NO ANIMATION)    //
//////////////////////////////////////////////////////////////////////

class ExpandableWhiteCard extends StatefulWidget {
  final String title;
  final Widget expandedContent;

  const ExpandableWhiteCard({
    super.key,
    required this.title,
    required this.expandedContent,
  });

  @override
  State<ExpandableWhiteCard> createState() => _ExpandableWhiteCardState();
}

class _ExpandableWhiteCardState extends State<ExpandableWhiteCard> {
  bool isOpen = true;

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.only(bottom: h * 0.02),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFDADADA)),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => isOpen = !isOpen),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.map, color: ThemeConfig.appColorLight),
                  SizedBox(width: w * 0.02),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: ThemeConfig.secondary14large,
                    ),
                  ),
                  Icon(
                    isOpen ? Icons.expand_less : Icons.expand_more,
                    color: ThemeConfig.appColorLight,
                    size: 30,
                  ),
                ],
              ),
            ),
          ),
          if (isOpen)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: widget.expandedContent,
            ),
        ],
      ),
    );
  }
}
