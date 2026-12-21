class Project {
  final String name;
  final String description;
  final String image;
  final String link;
  final String category;
  final List<String> tags;
  final String? contribution;

  Project(
    this.name,
    this.description,
    this.image,
    this.link, {
    this.category = 'Mobile App',
    this.tags = const ['Flutter'],
    this.contribution,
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
    contribution:
        'Led end-to-end mobile engineering and managed production deployment across Google Play and the App Store.',
  ),
  Project(
    'Toyota Rewards',
    'Your Toyota deserves the best- and so do you. Toyota Rewards is built to enhance your ownership experience by rewarding every genuine choice you make. Earn points on genuine parts and enjoy more value, every step of the way.',
    'assets/images/toyota_rewards.png',
    'https://play.google.com/store/apps/details?id=com.toyota.loyalty',
    category: 'Loyalty',
    tags: const ['Flutter', 'Loyalty', 'REST APIs'],
    contribution:
        'Owned the full lifecycle from on-site client kickoff and requirement gathering through architecture, development, and production deployment.',
  ),
  Project(
    'KE Consumption',
    'An internal employee app built for K-Electric (KE) employees to track and manage consumption details.',
    'assets/images/ke_consumption.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'Enterprise',
    tags: const ['Flutter', 'Enterprise', 'REST APIs'],
    contribution:
        'Owned end-to-end delivery from on-site client kickoff and requirement gathering through development to production deployment.',
  ),
  Project(
    'Paish Qadam',
    'An internal communication tool for all internal stakeholders to share information about Company vision, initiatives, events and activities. To cascade real time information and build a community of engaged subscribers.',
    'assets/images/paish_qadam.png',
    'https://play.google.com/store/apps/details?id=com.ke.paish_qadam&pcampaignid=web_share/',
    category: 'Enterprise',
    tags: const ['Flutter', 'Internal Comms', 'Real-time'],
    contribution:
        'Optimized HomeFeed UX, built Voucher Management, Deep Linking, Finance User flows & Push Notifications, and hardened the app for VAPT security compliance.',
  ),
  Project(
    'MensaPay',
    'MensaPay Digital Wallet App for Mensa issued Prepaid Cardholders. This version provides basic functions like enrollment, inquiry, transactions list, PIN reset/change, and a variety of self-service problems reporting.',
    'assets/images/mensaPay.png',
    'https://play.google.com/store/apps/details?id=com.mensaTechnology.mensapay&hl=en&gl=US',
    category: 'FinTech',
    tags: const ['Flutter', 'Digital Wallet', 'Prepaid Cards'],
    contribution:
        'Built Voucher Management and led the complete modern UI redesign across the application.',
  ),
  Project(
    'Unilever Smart Helmet Activo',
    'An IoT App to ensure the safety of riders by tracking their location, speed, Helmet Wear status, and Helmet Battery percentage from the Unilever Smart Helmet with offline data saving and auto-sync.',
    'assets/images/helmet.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'IoT',
    tags: const ['Flutter', 'IoT / BLE', 'Offline Sync'],
  ),
  Project(
    'Flutter Echo',
    'A Flutter Package for both iOS and Android to add an Echo widget for Audio Players.',
    'assets/icons/flutter.png',
    'https://pub.dev/packages/flutter_echo',
    category: 'Open Source',
    tags: const ['Dart', 'Flutter Package', 'Audio UI'],
  ),
  Project(
    'OCR APP',
    'An OCR app designed to read receipts and calculate time duration of defined time slots.',
    'assets/icons/flutter.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'AI / OCR',
    tags: const ['Flutter', 'OCR', 'Automation'],
  ),
  Project(
    'Express Link',
    'A HealthCare and E-Commerce app built to manage pharmaceutical business operations.',
    'assets/icons/flutter.png',
    'https://www.linkedin.com/in/awais-qazii',
    category: 'HealthTech',
    tags: const ['Flutter', 'E-Commerce', 'Pharma'],
  ),
  Project(
    'Pokemon App',
    'A practice project demonstrating Infinite Scrolling functionality in Flutter.',
    'assets/images/image.png',
    'https://github.com/AwaisQazii/pokemon_app',
    category: 'Open Source',
    tags: const ['Flutter', 'Pagination', 'REST API'],
  ),
];
