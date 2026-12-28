class Project {
  final String name;
  final String description;
  final String image;
  final String link;
  final String category;
  final List<String> tags;
  final String? contribution;
  final String role;
  final String problem;
  final String decision;
  final String outcome;

  Project(
    this.name,
    this.description,
    this.image,
    this.link, {
    this.category = 'Mobile App',
    this.tags = const ['Flutter'],
    this.contribution,
    this.role = 'Senior Flutter Engineer',
    this.problem = '',
    this.decision = '',
    this.outcome = '',
  });
}

List<Project> projectList = [
  Project(
    'NRSP EasyCash',
    'NRSP Super App brings your NRSP Microfinance Bank account to your phone. Open an account in minutes, check balances, move money, pay bills and manage your card — securely, any time.',
    'assets/images/nrsp_easycash.jpg',
    'https://play.google.com/store/apps/details?id=pk.com.nrspbank.superapp',
    category: 'FinTech',
    tags: const ['Flutter', 'Banking', 'Raast / IBFT'],
    role: 'Lead Mobile Engineer',
    contribution:
        'Led end-to-end mobile engineering and managed production deployment across Google Play and the App Store.',
    problem:
        'Customers needed a regulated digital banking app supporting instant CNIC onboarding, Raast/IBFT transfers, and strict SBP security requirements without forcing branch visits.',
    decision:
        'Structured modular Flutter feature boundaries around encrypted API layers, biometric/OTP checks, and predictable release sign-off workflows for both stores.',
    outcome:
        'Shipped live to production on Google Play and the App Store, handling daily account opening, transfers, utility bills, and card controls.',
  ),
  Project(
    'Toyota Rewards',
    'Your Toyota deserves the best- and so do you. Toyota Rewards is built to enhance your ownership experience by rewarding every genuine choice you make. Earn points on genuine parts and enjoy more value, every step of the way.',
    'assets/images/toyota_rewards.png',
    'https://play.google.com/store/apps/details?id=com.toyota.loyalty',
    category: 'Loyalty',
    tags: const ['Flutter', 'Loyalty', 'REST APIs'],
    role: 'End-to-End Owner',
    contribution:
        'Owned the full lifecycle from on-site client kickoff and requirement gathering through architecture, development, and production deployment.',
    problem:
        'Indus Motor Company needed to turn one-time genuine parts purchases into a trackable loyalty loop with clear complaint resolution inside one mobile product.',
    decision:
        'Ran on-site discovery workshops directly with client stakeholders to lock scope early, then built a clean API-driven Flutter app keeping points, offers, and history straightforward.',
    outcome:
        'Delivered on schedule from first kickoff meeting to public Google Play launch.',
  ),
  Project(
    'KE Consumption',
    'An internal employee app built for K-Electric (KE) employees to track and manage consumption details.',
    'assets/images/ke_consumption.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'Enterprise',
    tags: const ['Flutter', 'Enterprise', 'REST APIs'],
    role: 'End-to-End Owner',
    contribution:
        'Owned end-to-end delivery from on-site client kickoff and requirement gathering through development to production deployment.',
    problem:
        'K-Electric staff lacked a fast internal mobile tool to inspect and manage employee electricity consumption records without manual follow-ups.',
    decision:
        'Gathered business rules directly during on-site KE meetings and built a focused, low-friction Flutter workflow tied into internal enterprise APIs.',
    outcome:
        'Deployed internally for K-Electric employees, replacing slow manual lookups with direct self-service tracking.',
  ),
  Project(
    'Paish Qadam',
    'An internal communication tool for all internal stakeholders to share information about Company vision, initiatives, events and activities. To cascade real time information and build a community of engaged subscribers.',
    'assets/images/paish_qadam.png',
    'https://play.google.com/store/apps/details?id=com.ke.paish_qadam&pcampaignid=web_share/',
    category: 'Enterprise',
    tags: const ['Flutter', 'Internal Comms', 'VAPT'],
    role: 'Senior Flutter Engineer',
    contribution:
        'Optimized HomeFeed UX, built Voucher Management, Deep Linking, Finance User flows & Push Notifications, and hardened the app for VAPT security compliance.',
    problem:
        'The existing internal feed felt sluggish and lacked voucher workflows, deep-linked notifications, dedicated finance user flows, and formal VAPT sign-off.',
    decision:
        'Reworked HomeFeed rendering and caching, wired end-to-end deep linking with push notifications, separated finance role permissions cleanly, and closed VAPT security findings.',
    outcome:
        'Passed VAPT security review and shipped major UX and feature updates live on Google Play.',
  ),
  Project(
    'MensaPay',
    'MensaPay Digital Wallet App for Mensa issued Prepaid Cardholders. This version provides basic functions like enrollment, inquiry, transactions list, PIN reset/change, and a variety of self-service problems reporting.',
    'assets/images/mensaPay.png',
    'https://play.google.com/store/apps/details?id=com.mensaTechnology.mensapay&hl=en&gl=US',
    category: 'FinTech',
    tags: const ['Flutter', 'Digital Wallet', 'Prepaid Cards'],
    role: 'Flutter Engineer',
    contribution:
        'Built Voucher Management and led the complete modern UI redesign across the application.',
    problem:
        'Prepaid cardholders were using an aging interface that made everyday wallet checks, PIN changes, and voucher redemptions slow and cluttered.',
    decision:
        'Implemented Voucher Management against existing wallet endpoints while systematically migrating every screen to a cleaner, consistent UI layer without breaking live flows.',
    outcome:
        'Delivered the full visual overhaul and voucher functionality to production cardholders on Google Play.',
  ),
  Project(
    'Unilever Smart Helmet Activo',
    'An IoT App to ensure the safety of riders by tracking their location, speed, Helmet Wear status, and Helmet Battery percentage from the Unilever Smart Helmet with offline data saving and auto-sync.',
    'assets/images/helmet.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'IoT',
    tags: const ['Flutter', 'IoT / BLE', 'Offline Sync'],
    role: 'Mobile Engineer',
    problem:
        'Field riders frequently lost cellular coverage while wearing smart helmets, risking dropped location, speed, and helmet-status telemetry.',
    decision:
        'Paired hardware telemetry ingestion with a local offline queue that persists sensor records and automatically reconciles them when connectivity returns.',
    outcome:
        'Kept rider safety logs reliable across low-signal routes without manual intervention.',
  ),
  Project(
    'Flutter Echo',
    'A Flutter Package for both iOS and Android to add an Echo widget for Audio Players.',
    'assets/icons/flutter.png',
    'https://pub.dev/packages/flutter_echo',
    category: 'Open Source',
    tags: const ['Dart', 'Flutter Package', 'Audio UI'],
    role: 'Package Author',
    problem:
        'Flutter audio apps often had to hand-build simple visual echo indicators separately for Android and iOS.',
    decision:
        'Isolated the animation and layout logic into a lightweight, zero-bloat Dart widget published directly to pub.dev.',
    outcome:
        'Reusable cross-platform package installable by any Flutter project.',
  ),
  Project(
    'OCR APP',
    'An OCR app designed to read receipts and calculate time duration of defined time slots.',
    'assets/icons/flutter.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'AI / OCR',
    tags: const ['Flutter', 'OCR', 'Automation'],
    role: 'Flutter Engineer',
    problem:
        'Manually transcribing timestamps from printed receipts to compute slot durations was slow and error-prone.',
    decision:
        'Added on-device receipt text recognition paired with targeted parsing rules to extract and calculate duration slots automatically.',
    outcome:
        'Reduced manual entry time while keeping the flow usable straight from a phone camera.',
  ),
  Project(
    'Express Link',
    'A HealthCare and E-Commerce app built to manage pharmaceutical business operations.',
    'assets/icons/flutter.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'HealthTech',
    tags: const ['Flutter', 'E-Commerce', 'Pharma'],
    role: 'Flutter Engineer',
    problem:
        'Pharmaceutical ordering and catalog workflows needed a unified mobile storefront for day-to-day business operations.',
    decision:
        'Built clear product browsing, cart, and order-tracking flows tailored for repeat B2B/B2C pharmaceutical ordering.',
    outcome:
        'Streamlined mobile order management across healthcare distribution teams.',
  ),
  Project(
    'Pokemon App',
    'A practice project demonstrating Infinite Scrolling functionality in Flutter.',
    'assets/images/image.png',
    'https://github.com/AwaisQazii/pokemon_app',
    category: 'Open Source',
    tags: const ['Flutter', 'Pagination', 'REST API'],
    role: 'Personal Project',
    problem:
        'Testing smooth paginated REST loading without firing duplicate page requests or janking list scrolling.',
    decision:
        'Implemented scroll-threshold pagination with clear loading and error states over the public PokéAPI.',
    outcome:
        'Public GitHub reference project demonstrating clean infinite-scroll state handling.',
  ),
];
