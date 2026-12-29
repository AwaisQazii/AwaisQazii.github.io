class CareerRole {
  final String title;
  final String period;
  final String? subtitle;
  final String summary;
  final List<String> skills;
  final bool isCurrent;

  const CareerRole({
    required this.title,
    required this.period,
    this.subtitle,
    required this.summary,
    required this.skills,
    this.isCurrent = false,
  });
}

class CareerCompany {
  final String company;
  final String employmentType;
  final String location;
  final List<CareerRole> roles;

  const CareerCompany({
    required this.company,
    required this.employmentType,
    required this.location,
    required this.roles,
  });
}

const List<CareerCompany> careerTimeline = [
  CareerCompany(
    company: 'Covalent',
    employmentType: 'Full-time',
    location: 'Karachi, Pakistan · On-site',
    roles: [
      CareerRole(
        title: 'Sr. Mobility Engineer (Flutter)',
        period: 'Aug 2025 – Present',
        subtitle: 'Flutter Team Lead',
        summary:
            'Leading Flutter engineering delivery alongside project management, client-side business requirement sessions, SOW scoping, and production store releases.',
        skills: [
          'Flutter Team Lead',
          'Project Management',
          'Business Meetings',
          'Enterprise Delivery',
        ],
        isCurrent: true,
      ),
      CareerRole(
        title: 'Flutter Developer',
        period: 'Jan 2024 – Aug 2025 · 1 yr 8 mos',
        summary:
            'Owned end-to-end mobile application development in Flutter with Node.js backend integrations across production client apps.',
        skills: [
          'Flutter',
          'Node.js',
          'Mobile App Development',
          'REST APIs',
        ],
      ),
    ],
  ),
  CareerCompany(
    company: 'Teknoloje Solutions',
    employmentType: 'Full-time',
    location: 'Karachi, Pakistan · On-site',
    roles: [
      CareerRole(
        title: 'Flutter Developer',
        period: 'Apr 2023 – Jan 2024 · 10 mos',
        summary:
            'Built cross-platform Flutter applications and Node.js API integrations for production mobile products.',
        skills: ['Flutter', 'Node.js', 'REST APIs'],
      ),
    ],
  ),
  CareerCompany(
    company: 'EuSopht',
    employmentType: 'Full-time',
    location: 'Karachi, Pakistan · On-site',
    roles: [
      CareerRole(
        title: 'Flutter Developer',
        period: 'Jun 2022 – Apr 2023 · 11 mos',
        summary:
            'Developed production Flutter mobile applications covering core UI architecture and backend integration.',
        skills: ['Flutter', 'Dart', 'Mobile Application Development'],
      ),
    ],
  ),
];

class ExperienceEntry {
  final String title;
  final String organization;
  final String role;
  final String domain;
  final String image;
  final String summary;
  final List<String> highlights;
  final List<String> tags;
  final String? link;

  const ExperienceEntry({
    required this.title,
    required this.organization,
    required this.role,
    required this.domain,
    required this.image,
    required this.summary,
    required this.highlights,
    required this.tags,
    this.link,
  });
}

const List<ExperienceEntry> experienceList = [
  ExperienceEntry(
    title: 'KE Consumption',
    organization: 'K-Electric (KE)',
    role: 'End-to-End Owner',
    domain: 'Enterprise',
    image: 'assets/images/ke_consumption.png',
    summary:
        'Owned the internal K-Electric employee app from on-site client kickoff through production rollout.',
    highlights: [
      'Ran on-site requirement sessions directly with K-Electric stakeholders to lock business rules and delivery scope.',
      'Built a low-friction Flutter workflow tied into internal enterprise APIs for employee electricity consumption tracking.',
      'Deployed internally to replace slow manual lookups with direct self-service access.',
    ],
    tags: ['Flutter', 'Enterprise', 'REST APIs', 'Client Discovery'],
  ),
  ExperienceEntry(
    title: 'Paish Qadam',
    organization: 'K-Electric (KE)',
    role: 'Senior Flutter Engineer',
    domain: 'Enterprise',
    image: 'assets/images/paish_qadam.png',
    summary:
        'Led UX performance work, core feature additions, and security hardening for K-Electric\'s internal stakeholder communications app.',
    highlights: [
      'Reworked HomeFeed rendering and caching to remove sluggish feed scrolling.',
      'Built Voucher Management, end-to-end Deep Linking wired with Push Notifications, and separated Finance user role flows.',
      'Closed VAPT security findings and shipped major updates live to Google Play.',
    ],
    tags: ['Flutter', 'Deep Linking', 'Push Notifications', 'VAPT'],
    link:
        'https://play.google.com/store/apps/details?id=com.ke.paish_qadam&pcampaignid=web_share/',
  ),
  ExperienceEntry(
    title: 'MensaPay',
    organization: 'Mensa Technology',
    role: 'Flutter Engineer',
    domain: 'FinTech',
    image: 'assets/images/mensaPay.png',
    summary:
        'Implemented Voucher Management and led a complete UI overhaul across the prepaid cardholder digital wallet.',
    highlights: [
      'Built Voucher Management against existing wallet APIs for prepaid cardholders.',
      'Migrated every screen from an aging interface to a cleaner, consistent UI layer without disrupting live enrollment, transaction, or PIN flows.',
      'Shipped the full visual redesign and voucher features to production users on Google Play.',
    ],
    tags: ['Flutter', 'Digital Wallet', 'Prepaid Cards', 'UI Redesign'],
    link:
        'https://play.google.com/store/apps/details?id=com.mensaTechnology.mensapay&hl=en&gl=US',
  ),
];
