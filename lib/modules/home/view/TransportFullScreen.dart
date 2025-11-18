import 'package:flutter/material.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/modules/home/view/home_view.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

// Localization
import 'package:medcub/l10n/app_localizations.dart';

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
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ThemeConfig.blackColor),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen(client: client)),
            );
          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: Row(
                  children: [
                    Text("John Connor", style: ThemeConfig.black16large),
                    SizedBox(width: 8),
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage("assets/user.png"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: h * 0.03),

              // CASE TITLE
              Text(t.tsCaseReference, style: ThemeConfig.black24medium),
              SizedBox(height: h * 0.01),

              Text(t.tsTransportNumber, style: ThemeConfig.black16light),

              SizedBox(height: h * 0.03),

              // Expandable Cards
              ExpandableBlueCard(
                title: t.tsOverview,
                subtitle: "Stockholm, SE, 15 Oct to 17 Oct",
                expandedContent: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [travelPlanContent(context)],
                ),
              ),

              ExpandableBlueCard(
                title: t.tsMedicalInformation,
                subtitle: "Step 1b – Airline, Stretcher",
                expandedContent: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [travelPlanContent(context)],
                ),
              ),

              ExpandableBlueCard(
                title: t.tsRepatriationInformation,
                subtitle: "Traveled Alone, 1",
                expandedContent: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [travelPlanContent(context)],
                ),
              ),

              // SizedBox(height: h * 0.02),
              ExpandableBlueCard(
                title: t.tsTravelPlan,
                subtitle: "Traveled Alone, 1",
                expandedContent: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [travelPlanContent(context)],
                ),
              ),

              SizedBox(height: h * 0.04),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- TRAVEL PLAN ----------
  Widget travelPlanContent(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(t.tsMissionTimeline, style: ThemeConfig.black16medium),

            SizedBox(width: h * 0.01),

            // IN PROGRESS CHIP
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Color(0xFFE3F9EC),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                t.tsInProgress,
                style: const TextStyle(
                  color: Color(0xFF1FA65C),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(width: 10),

            // UPDATE BUTTON → Flexible width
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ThemeConfig.appColorLight),
                  ),
                  child: Text(
                    t.tsUpdate,
                    style: ThemeConfig.secondary14bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        ),

        Text(t.tsEscortFlying, style: const TextStyle(fontSize: 14)),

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
                sectionRow(Icons.select_all_rounded, t.tsEscort),
                SizedBox(height: h * 0.02),

                sectionRow(Icons.person, t.tsEscortName),
                sectionRow(Icons.medical_services, t.tsPortableOxygen),

                SizedBox(height: h * 0.02),
                Divider(color: Colors.grey[300]),
                SizedBox(height: h * 0.02),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionRow(Icons.flight, t.tsEscortFlight),
                    SizedBox(height: h * 0.02),
                    Row(
                      children: [
                        sectionRow(Icons.calendar_today, "15 Oct"),
                        SizedBox(width: h * 0.01),
                        sectionRow(Icons.access_time, "09:00"),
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
                        color: ThemeConfig.appColorLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        t.tsViewDetails,
                        style: TextStyle(color: ThemeConfig.whiteColor),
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
        Icon(icon, size: 22, color: Colors.black87),
        if (!iconOnly) ...[
          const SizedBox(width: 8),
          Text(text, style: ThemeConfig.black14light),
        ],
      ],
    );
  }
}

//////////////////////////////////////////////////////////////////
//                EXPANDABLE BLUE CARD WIDGET                   //
//////////////////////////////////////////////////////////////////

class ExpandableBlueCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final Widget expandedContent;

  const ExpandableBlueCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.expandedContent,
  });

  @override
  State<ExpandableBlueCard> createState() => _ExpandableBlueCardState();
}

class _ExpandableBlueCardState extends State<ExpandableBlueCard>
    with SingleTickerProviderStateMixin {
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
          // HEADER
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => setState(() => isOpen = !isOpen),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Texts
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

                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.expand_more,
                      size: 32,
                      color: ThemeConfig.whiteColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // CONTENT
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 250),
            crossFadeState: isOpen
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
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
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
//                EXPANDABLE WHITE CARD WIDGET                  //
//////////////////////////////////////////////////////////////////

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
  bool isOpen = true; // travel plan is expanded by default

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
          // HEADER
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
                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.expand_more,
                      color: ThemeConfig.appColorLight,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // CONTENT
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 250),
            crossFadeState: isOpen
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: widget.expandedContent,
            ),
          ),
        ],
      ),
    );
  }
}
