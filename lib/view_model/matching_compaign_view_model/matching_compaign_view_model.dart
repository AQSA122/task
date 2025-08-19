import 'package:task/export.dart';

class MatchCampaignController extends GetxController  with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  var campaigns = <Campaign>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCampaigns();
    tabController = TabController(length: 3, vsync: this);
  }

  void loadCampaigns() {
    campaigns.assignAll([
      Campaign(
        image: AppImages.view,
        title: '회사명 나오는 자리',
        subtitle: '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나',
        tags: ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
      ),
      Campaign(
        image: AppImages.food,
        title: '회사명 나오는 자리',
        subtitle: '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나',
        tags: ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
      ),
      Campaign(
        image: AppImages.party,
        title: '회사명 나오는 자리',
        subtitle: '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나',
        tags: ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
      ),
      Campaign(
        image: AppImages.family,
        title: '회사명 나오는 자리',
        subtitle: '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나',
        tags: ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
      ),
      Campaign(
        image: AppImages.lunch,
        title: '회사명 나오는 자리',
        subtitle: '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나',
        tags: ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
      ),
    ]);
  }
}
