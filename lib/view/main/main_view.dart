import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:flutter_portfolio/view/main/components/navigation_bar.dart';

import '../../view model/responsive.dart';
import 'components/drawer/drawer.dart';
import 'components/floating_chat_box.dart';
import 'components/navigation_button_list.dart';

class MainView extends StatefulWidget {
  const MainView({super.key, required this.pages});

  final List<Widget> pages;

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    portfolioScrollController.addListener(syncActiveSectionFromScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final initialSection = PortfolioSection.fromFragment(Uri.base.fragment);
      if (initialSection != null && initialSection != PortfolioSection.home) {
        scrollToSection(initialSection, animate: false, syncUrl: false);
      }
    });
  }

  @override
  Future<bool> didPushRouteInformation(RouteInformation routeInformation) async {
    final fragment = routeInformation.uri.fragment.isNotEmpty
        ? routeInformation.uri.fragment
        : routeInformation.uri.path;
    final section = PortfolioSection.fromFragment(fragment);
    if (section != null) {
      await scrollToSection(section, animate: true, syncUrl: false);
      return true;
    }
    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    portfolioScrollController.removeListener(syncActiveSectionFromScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sections = PortfolioSection.values;
    return Scaffold(
      drawer: const CustomDrawer(),
      body: Stack(
        children: [
          Center(
            child: Column(
              children: [
                kIsWeb && !Responsive.isLargeMobile(context)
                    ? const SizedBox(
                        height: defaultPadding,
                      )
                    : const SizedBox(
                        height: defaultPadding / 2,
                      ),
                const SizedBox(
                  height: 76,
                  child: TopNavigationBar(),
                ),
                if (Responsive.isLargeMobile(context))
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: defaultPadding / 2),
                    child: Center(child: NavigationButtonList()),
                  ),
                Expanded(
                  flex: 9,
                  child: SingleChildScrollView(
                    controller: portfolioScrollController,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    child: Column(
                      children: List.generate(widget.pages.length, (index) {
                        if (index < sections.length) {
                          return KeyedSubtree(
                            key: sectionKeys[sections[index]],
                            child: widget.pages[index],
                          );
                        }
                        return widget.pages[index];
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            right: 20,
            bottom: 20,
            child: FloatingChatBox(),
          ),
        ],
      ),
    );
  }
}
