import '../../export.dart';
export 'package:task/export.dart';

class MatchCompaignView extends StatefulWidget {
  const MatchCompaignView({super.key});

  @override
  State<MatchCompaignView> createState() => _MatchCompaignViewState();
}

class _MatchCompaignViewState extends State<MatchCompaignView> with TickerProviderStateMixin {

  final MatchCampaignController controller = Get.put(MatchCampaignController());

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpacer(40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                      onTap: () => Get.back(),
                      child: SvgPicture.asset(AppImages.backArrow)),
                  verticalSpacer(8),
                  customText(
                    text: "캠페인 매칭",
                    fontWeight: FontWeight.w600,
                    fontSize: 28,
                    color: AppColors.grey,
                  ),

                ],
              ),
            ),

                 TabBar( controller: controller.tabController, isScrollable: false, tabAlignment: TabAlignment.fill, padding: EdgeInsets.zero, labelColor: AppColors.grey, unselectedLabelColor: AppColors.blackShade, dividerColor:AppColors.blackShade, indicatorPadding: EdgeInsets.zero, splashFactory: NoSplash.splashFactory, indicatorSize: TabBarIndicatorSize.tab, labelPadding: EdgeInsets.symmetric(horizontal: 16.w), indicator: UnderlineTabIndicator( borderSide: BorderSide(width: 2.w, color: AppColors.purpleShade), insets: EdgeInsets.fromLTRB(0.w, 0, 0, 0.h), ), labelStyle: TextStyle( fontSize: 14.sp, color: AppColors.blackShade, fontFamily: GoogleFonts.inter().fontFamily, fontWeight: FontWeight.w600, ), unselectedLabelStyle: TextStyle( fontSize: 14.sp, color: AppColors.grey, fontFamily: GoogleFonts.inter().fontFamily, fontWeight: FontWeight.w500, ), tabs: const [ Tab(text: "텍스트"), Tab(text: "진행중"), Tab(text: "완료"), ], ),

            Expanded(
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  Obx(() {
                    return ListView.builder(
                      padding: EdgeInsets.all(0.w),
                      itemCount: controller.campaigns.length,
                      itemBuilder: (context, index) {
                        final item = controller.campaigns[index];
                        return campaignCard(
                          image: item.image,
                          title: item.title,
                          subtitle: item.subtitle,
                          tags: item.tags,
                        );
                      },
                    );
                  }),
                  Center(child: Text("Second Tab Content")),
                  Center(child: Text("Third Tab Content")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
