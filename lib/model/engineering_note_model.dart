class NoteSection {
  final String heading;
  final String body;

  const NoteSection({
    required this.heading,
    required this.body,
  });
}

class EngineeringNote {
  final String number;
  final String topic;
  final String readTime;
  final String title;
  final String summary;
  final List<NoteSection> sections;
  final List<String> takeaways;
  final List<String> tags;

  const EngineeringNote({
    required this.number,
    required this.topic,
    required this.readTime,
    required this.title,
    required this.summary,
    required this.sections,
    required this.takeaways,
    required this.tags,
  });
}

const List<EngineeringNote> engineeringNotes = [
  EngineeringNote(
    number: '01',
    topic: 'SECURITY & FINTECH',
    readTime: '3 min read',
    title: 'Passing VAPT & SBP compliance in Flutter FinTech apps',
    summary:
        'Where banking and enterprise mobile builds usually fail security audits—and the concrete layers that keep them out of last-minute VAPT rework.',
    sections: [
      NoteSection(
        heading: 'THE REAL CONSTRAINT',
        body:
            'When shipping banking apps like NRSP EasyCash or hardening enterprise apps like Paish Qadam for VAPT sign-off, security cannot be a checklist run two days before store submission. Penetration testers go straight for local storage, network interception, rooted or jailbroken environments, screenshot leakage, and weak session lifecycles.',
      ),
      NoteSection(
        heading: 'LAYERS THAT HOLD UP',
        body:
            'We treat the client as untrusted from day one: pin TLS certificates with a rotation plan so expired pins never brick production, keep tokens out of plain SharedPreferences in favor of hardware-backed secure storage, enforce short-lived sessions with biometric or OTP re-verification on sensitive transfers, and strip debug logs and symbols from release builds.',
      ),
      NoteSection(
        heading: 'THE TRADE-OFF',
        body:
            'Strict root checks and aggressive SSL pinning reduce attack surface, but over-tuning them triggers false positives on older Android OEMs and locks out real customers. The right balance pairs defensive client checks with server-side enforcement—rate limits, device binding, and transaction signing—so the backend never relies solely on the mobile binary.',
      ),
    ],
    takeaways: [
      'Build VAPT controls into sprint 1—retrofitting certificate pinning and secure storage before launch almost always slips release dates.',
      'Define a certificate rotation plan before shipping pinned binaries to production.',
      'Treat mobile hardening as defense in depth; keep financial authorization enforced on the backend.',
    ],
    tags: ['Flutter', 'VAPT', 'SBP Compliance', 'FinTech Security'],
  ),
  EngineeringNote(
    number: '02',
    topic: 'RELEASE ENGINEERING',
    readTime: '3 min read',
    title: 'Shipping faster with Shorebird OTA + Fastlane pipelines',
    summary:
        'How to separate urgent Dart hotfixes from full store binaries without losing auditability or tripping Apple and Google review policies.',
    sections: [
      NoteSection(
        heading: 'THE REAL CONSTRAINT',
        body:
            'In production FinTech and loyalty apps, waiting 24 to 72 hours for App Store or Google Play review during a live UI regression or API payload change is painful. At the same time, manual builds on developer laptops lead to wrong signing keys, missed environment flags, and inconsistent store metadata.',
      ),
      NoteSection(
        heading: 'SPLITTING THE PIPELINE',
        body:
            'Fastlane owns full binary releases—version bumping, flavor selection, signing, build verification, and uploading cleanly to TestFlight and Play Console tracks. Shorebird sits alongside it strictly for scoped Dart-level patches when a production issue needs a fix in minutes rather than days.',
      ),
      NoteSection(
        heading: 'THE TRADE-OFF',
        body:
            'OTA patching is not a replacement for store releases. Native plugin changes, permission updates, SDK upgrades, and major features still go through Fastlane and full store review to stay within App Store and Play Store compliance rules. Every Shorebird patch is pinned to its exact release commit so nothing drifts.',
      ),
    ],
    takeaways: [
      'Automate binary signing and store uploads with Fastlane before introducing OTA patching.',
      'Limit Shorebird patches to scoped Dart fixes—never use OTA to bypass review for native or policy-sensitive changes.',
      'Tag every patch against its exact release build so rollback and QA checks stay predictable.',
    ],
    tags: ['Shorebird', 'Fastlane', 'CI/CD', 'Store Compliance'],
  ),
  EngineeringNote(
    number: '03',
    topic: 'DELIVERY & ARCHITECTURE',
    readTime: '2 min read',
    title: 'Bridging client discovery, SOWs, and mobile architecture',
    summary:
        'Why sitting in kickoff workshops with enterprise stakeholders prevents more technical debt than any state-management choice.',
    sections: [
      NoteSection(
        heading: 'THE REAL CONSTRAINT',
        body:
            'Most expensive rewrites on enterprise builds—whether an internal K-Electric workflow, a Toyota loyalty loop, or a banking onboarding flow—do not come from choosing Riverpod over BLoC. They come from hidden backend limits, unverified third-party APIs, or unclear role permissions discovered halfway through development.',
      ),
      NoteSection(
        heading: 'WORKING UPSTREAM BEFORE CODING',
        body:
            // 'Sitting directly in discovery and requirement sessions with teams like Upaisa, LOLC, and K-Electric lets engineering validate assumptions while the SOW is still being shaped. Before locking estimates, we map every third-party integration (CNIC/KYC, payment gateways, deep links, WebViews), confirm API ownership, and separate phase-1 essentials from later phases.',
            'Sitting directly in discovery and requirement sessions with enterprise teams like K-Electric, NRSP Bank, and Toyota lets engineering validate assumptions while the SOW is still being shaped. Before locking estimates, we map every third-party integration (CNIC/KYC, payment gateways, deep links, WebViews), confirm API ownership, and separate phase-1 essentials from later phases.',
      ),
      NoteSection(
        heading: 'THE TRADE-OFF',
        body:
            'Spending an extra week on discovery and SOW clarity can feel slower at kickoff than jumping straight into UI screens. In practice, it avoids mid-sprint scope shocks, keeps delivery cost-effective, and gives the mobile codebase clean module boundaries that match how the business actually works.',
      ),
    ],
    takeaways: [
      'Validate third-party and internal API contracts before locking mobile timelines in an SOW.',
      'Turn business roles and edge cases into explicit module boundaries early.',
      'Clear upfront scoping beats late-stage refactoring every time.',
    ],
    tags: ['Client Discovery', 'SOW', 'Architecture', 'Team Lead'],
  ),
];
