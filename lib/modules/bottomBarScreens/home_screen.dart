import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/vendor_story_model.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/home/widgets/PaymentWidget.dart';
import 'package:maezum/modules/home/widgets/faqWidget.dart';
import 'package:maezum/modules/home/widgets/joinUs.dart';
import 'package:maezum/modules/home/widgets/slidersWidget.dart';
import 'package:maezum/modules/home/widgets/tips.dart';
import 'package:maezum/modules/home/widgets/torathCheefs.dart';
import 'package:maezum/modules/vendors_status/StoryWrapperScreen.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/components/AppTitleWidget.dart';
import 'package:maezum/shared/util/size_config.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);

        final hasData = cubit.slidersList.isNotEmpty;

        if (state is AppLoadingState && !hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: Colors.amber)),
          );
        }

        if (state is HomeAppErrorState && !hasData) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('حدث خطأ أثناء تحميل البيانات'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: cubit.getHomeSection,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          );
        }

        final vendorsStatus = cubit.vendorSotry;
        final sliders = cubit.slidersList;
        return Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
            title: const AppTitleWidget(),
          ),
          body: SafeArea(
            child: Stack(
              children: [
                RefreshIndicator(
                  color: Colors.amber,
                  onRefresh: () async {
                    await cubit.getHomeSection();
                    cubit.changeSelectedCategory(0);
                  },
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: [
                      SliverToBoxAdapter(child: SlidersWidget(sliders)),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .1),
                      ),

                      SliverToBoxAdapter(
                        child: TipsScreen(cubit.tipTile, cubit.mainTip),
                      ),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .1),
                      ),

                      // 4. الشيفات (CheefWidget)
                      // SliverToBoxAdapter(
                      //   child: CheefWidget(vendors, cubit.vendorsTitle),
                      // ),
                      SliverToBoxAdapter(
                        child: SectionTitleScreen(title: "الشيفات و المطابخ"),
                      ),
                      // 2. قسم حالات الشيفات (Stories)
                      if (vendorsStatus.isNotEmpty)
                        SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: SizeConfig.defaultSize! * 1,
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  itemCount: vendorsStatus.length,
                                  itemBuilder: (context, index) {
                                    return _buildStoryCircle(
                                      context,
                                      vendorsStatus,
                                      index,
                                    );
                                  },
                                ),
                              ),
                              const Divider(
                                height: 1,
                                color: Color(0xFFEEEEEE),
                              ),
                            ],
                          ),
                        ),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .3),
                      ),

                      SliverToBoxAdapter(child: const TorathCheefs()),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .3),
                      ),

                      // 5. بانر إعلاني
                      SliverToBoxAdapter(
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          margin: const EdgeInsets.symmetric(horizontal: 15),
                          child: Image(
                            image: AssetImage("asset/images/a1.jpg"),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height:
                            SizeConfig.defaultSize! *
                                2.5, // تم استبدال الحساب المعقد بارتفاع ثابت أوضح
                          ),
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .3),
                      ),

                      SliverToBoxAdapter(child: const JoinusWidget()),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .3),
                      ),

                      // 6. الأسئلة الشائعة
                      SliverToBoxAdapter(
                        child: FaqWidget(
                          cubit.faq,
                          cubit.faqTitle,
                          cubit.allFaqs,
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: SizedBox(height: SizeConfig.defaultSize! * .1),
                      ),

                      // 7. طرق الدفع
                      SliverToBoxAdapter(
                        child: PaymentWidget(cubit.paymentMethods),
                      ),

                      const SliverToBoxAdapter(child: SizedBox(height: 80)),
                    ],
                  ),
                ),

                // الظل العلوي (Shadow)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: double.infinity,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStoryCircle(
      BuildContext context,
      List<VendorStory> allVendors,
      int index,
      ) {
    final vendor =
    allVendors[index]; // هنجيب بيانات الشيف الحالي من القائمة بالـ index

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StoryWrapperScreen(
              allVendors: allVendors, // القائمة كاملة
              initialIndex: index, // رقم الشيف اللي ضغطت عليه
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.amber, width: 2.5),
              ),
              child: CircleAvatar(
                radius: 32,
                backgroundColor: Colors.grey[100],
                backgroundImage: (vendor.vendorLogo ?? '').isNotEmpty
                    ? CachedNetworkImageProvider(vendor.vendorLogo!)
                    : null,
                child: (vendor.vendorLogo ?? '').isEmpty
                    ? const Icon(Icons.storefront, color: Colors.grey)
                    : null,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 75,
              child: Text(
                vendor.vendorName ?? '',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}