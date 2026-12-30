import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum PortfolioSection {
  home('home', 'Home'),
  projects('projects', 'Work'),
  experience('experience', 'Experience'),
  notes('notes', 'Notes'),
  about('about', 'About'),
  services('services', 'Services'),
  contact('contact', 'Contact');

  final String slug;
  final String label;

  const PortfolioSection(this.slug, this.label);

  static PortfolioSection? fromFragment(String fragment) {
    final cleaned = fragment.replaceAll('/', '').trim().toLowerCase();
    if (cleaned == 'work') return PortfolioSection.projects;
    if (cleaned == 'writing') return PortfolioSection.notes;
    for (final section in PortfolioSection.values) {
      if (section.slug == cleaned) return section;
    }
    return null;
  }
}

final ScrollController portfolioScrollController = ScrollController();

final Map<PortfolioSection, GlobalKey> sectionKeys = {
  for (final section in PortfolioSection.values) section: GlobalKey(),
};

final ValueNotifier<PortfolioSection> activeSectionNotifier =
    ValueNotifier<PortfolioSection>(PortfolioSection.home);

bool _isProgrammaticScroll = false;

void updateUrlFragment(PortfolioSection section) {
  SystemNavigator.routeInformationUpdated(
    uri: Uri(path: '/', fragment: section.slug),
    replace: true,
  );
}

Future<void> scrollToSection(
  PortfolioSection section, {
  bool animate = true,
  bool syncUrl = true,
}) async {
  activeSectionNotifier.value = section;
  if (syncUrl) {
    updateUrlFragment(section);
  }

  final context = sectionKeys[section]?.currentContext;
  if (context == null) return;

  final disableMotion = MediaQuery.disableAnimationsOf(context);
  _isProgrammaticScroll = true;
  try {
    if (section == PortfolioSection.home && portfolioScrollController.hasClients) {
      await portfolioScrollController.animateTo(
        0,
        duration: (!animate || disableMotion)
            ? Duration.zero
            : const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      await Scrollable.ensureVisible(
        context,
        duration: (!animate || disableMotion)
            ? Duration.zero
            : const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        alignment: 0.0,
      );
    }
  } finally {
    _isProgrammaticScroll = false;
  }
}

void syncActiveSectionFromScroll() {
  if (_isProgrammaticScroll) return;

  PortfolioSection current = PortfolioSection.home;
  double closestDistance = double.infinity;

  for (final section in PortfolioSection.values) {
    final ctx = sectionKeys[section]?.currentContext;
    if (ctx == null) continue;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) continue;

    final top = box.localToGlobal(Offset.zero).dy;
    final distance = (top - 96).abs();
    if (top <= 240 && distance < closestDistance) {
      closestDistance = distance;
      current = section;
    }
  }

  if (activeSectionNotifier.value != current) {
    activeSectionNotifier.value = current;
    updateUrlFragment(current);
  }
}
