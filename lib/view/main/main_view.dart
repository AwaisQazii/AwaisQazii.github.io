import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:flutter_portfolio/view/main/components/navigation_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'components/back_to_top_button.dart';
import 'components/dark_snow_background.dart';
import 'components/drawer/drawer.dart';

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
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final horizontalPadding = isMobile ? 20.0 : 40.0;

    return Scaffold(
      drawer: isMobile ? const CustomDrawer() : null,
      body: SelectionArea(
        child: Stack(
          children: [
            const Positioned.fill(
              child: DarkSnowBackground(),
            ),
            Column(
              children: [
                const TopNavigationBar(),
                Expanded(
                  child: SingleChildScrollView(
                    controller: portfolioScrollController,
                    physics: const ClampingScrollPhysics(),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: contentMaxWidth,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: List.generate(widget.pages.length, (i) {
                              if (i < sections.length) {
                                return KeyedSubtree(
                                  key: sectionKeys[sections[i]],
                                  child: widget.pages[i],
                                );
                              }
                              return widget.pages[i];
                            }),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Positioned(
              right: 24,
              bottom: 24,
              child: BackToTopButton(),
            ),
          ],
        ),
      ),
    );
  }
}
