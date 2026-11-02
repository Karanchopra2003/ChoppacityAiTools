
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: const CustomAppBar(title: 'About Me'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 32),

            _sectionHeading(context, 'MY STORY', 'Professional Profile'),
            const SizedBox(height: 12),
            Text(
              'I’m a Bilingual Engineer with 2 years of experience in '
                  'designing, developing, and maintaining mobile applications. '
                  'At Nichi-In Software Solutions, I contribute to mobile and '
                  'enterprise application development for Japanese and Indian '
                  'clients, combining engineering skills with Japanese language '
                  'proficiency to support technical communication and collaboration.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'My experience spans Flutter, native Android development, '
                  'computer vision, application architecture, and backend '
                  'integration. Alongside my professional work, I am actively '
                  'expanding my knowledge of Artificial Intelligence, Machine '
                  'Learning, and Generative AI.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'EXPERIENCE', 'Professional Journey'),
            const SizedBox(height: 18),
            const _TimelineEntry(
              title: 'Bilingual Engineer',
              organization: 'Nichi-In Software Solutions Pvt. Ltd.',
              period: 'February 2026 – Present',
              location: 'Bengaluru, India · On-site',
              description:
              'Contributing to the development and maintenance of '
                  'mobile and enterprise applications for Japanese and '
                  'Indian clients.',
              tags: ['Flutter', 'Kotlin', 'Mobile Development', 'Japanese'],
              isFirst: true,
            ),
            const _TimelineEntry(
              title: 'Trainee Engineer',
              organization: 'Nichi-In Software Solutions Pvt. Ltd.',
              period: 'December 2024 – January 2026',
              location: 'Bengaluru, India · On-site',
              description:
              'Worked on application development, maintenance, '
                  'technical implementation, and project training while '
                  'developing software engineering and Japanese language skills.',
              tags: ['Flutter', 'Android', 'Application Development'],
              isLast: true,
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'WHAT I HAVE WORKED ON', 'Project Experience'),
            const SizedBox(height: 16),
            const _ExperienceProject(
              title: 'Smart Manufacturing & Quality Control',
              description:
              'Developed a digital shop-floor quality control application '
                  'to replace manual paper-based control cards across 15+ '
                  'industrial modules, including Work Orders, Jig Setup, '
                  'Production, QC Verification, and Patrol.',
              details:
              'Implemented modular architecture using Clean Architecture, '
                  'MVVM, and Riverpod, with role-based dashboards, REST API '
                  'integration, and offline data synchronization.',
              technologies: 'Flutter · Kotlin · Riverpod · REST APIs',
            ),
            const _ExperienceProject(
              title: 'Image-Based Measurement Application',
              description:
              'Developed an Android measurement application using Kotlin, '
                  'Jetpack Compose, CameraX, and OpenCV.',
              details:
              'Implemented camera calibration using ArUco markers to '
                  'improve measurement accuracy and support real-world '
                  'dimension estimation.',
              technologies: 'Kotlin · Jetpack Compose · CameraX · OpenCV',
            ),
            const _ExperienceProject(
              title: 'School Management System Migration',
              description:
              'Migrated a six-year-old legacy Android/iOS application '
                  'to a newer Flutter SDK version.',
              details:
              'Upgraded deprecated plugins, refactored routing architecture, '
                  'integrated Firebase Crashlytics, and resolved cross-platform '
                  'compatibility issues.',
              technologies: 'Flutter · Dart · Firebase',
            ),
            const _ExperienceProject(
              title: 'Event Attendance & Check-In',
              description:
              'Developed an event check-in application with QR and '
                  'barcode scanning for ticket validation.',
              details:
              'Integrated hardware printer support for attendee QR badges '
                  'and live REST API backend synchronization.',
              technologies: 'Flutter · REST APIs · QR/Barcode · Printer Integration',
            ),
            const _ExperienceProject(
              title: 'Tourism Guide Applications',
              description:
              'Maintained legacy native Android tourism applications '
                  'and developed a shared Flutter application for multiple cities.',
              details:
              'Worked on applications for Gose, Nara, and Kashiba, '
                  'using reusable UI components and shared functionality '
                  'to reduce duplicated development work.',
              technologies: 'Flutter · Kotlin · Java',
            ),
            const _ExperienceProject(
              title: 'AI Assistant & On-Device Speech',
              description:
              'Worked on local SQLite database schemas, SQL queries, '
                  'and data migration pipelines for offline prompt assets, '
                  'rule workflows, and user data imports.',
              details:
              'Worked with English/Japanese offline speech processing '
                  'using Picovoice Leopard and Cheetah, Falcon speaker '
                  'diarization, and asynchronous PCM audio handling.',
              technologies: 'Flutter · SQL · SQLite · Picovoice SDK',
            ),
            const _ExperienceProject(
              title: 'Product Design & Personalization Platform',
              description:
              'Developed responsive UI screens for a merchandise '
                  'customization platform covering products such as mugs and bags.',
              details:
              'Integrated REST APIs, resolved UI/UX issues, and configured '
                  'Google Analytics and Firebase tracking during the initial phase.',
              technologies: 'Flutter · Dart · Firebase · REST APIs',
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'EARLIER EXPERIENCE', 'Internships'),
            const SizedBox(height: 16),
            const _SimpleInfoCard(
              icon: Icons.memory_rounded,
              title: 'Embedded Systems Intern',
              subtitle: 'Apsis Solutions · February 2024',
              description:
              'Designed and simulated an automated streetlight control '
                  'system and an obstacle-avoiding robot using Arduino, C++, '
                  'and hardware sensors through Tinkercad.',
              tags: ['Arduino', 'C++', 'Tinkercad'],
            ),
            const SizedBox(height: 12),
            const _SimpleInfoCard(
              icon: Icons.code_rounded,
              title: 'Technical Training Intern',
              subtitle: '10 Seconds · October 2023',
              description:
              'Strengthened programming fundamentals, data structures, '
                  'and algorithmic problem-solving through hands-on coding '
                  'exercises in collaboration with Cambridge Institute of Technology.',
              tags: ['Programming', 'DSA', 'Problem Solving'],
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'PERSONAL WORK', 'Independent Projects'),
            const SizedBox(height: 16),
            const _SimpleInfoCard(
              icon: Icons.smart_toy_outlined,
              title: 'CHOPPACITY AI',
              subtitle: 'Multi-Modal AI & Agentic RAG Hub',
              description:
              'A modular AI platform integrating a 101-class Food Image '
                  'Classifier, supervised ML/NLP utilities, a Retrieval-Augmented '
                  'Generation document Q&A pipeline, and a stateful agentic router.',
              tags: [
                'Python',
                'Deep Learning',
                'LangChain',
                'LangGraph',
                'RAG',
              ],
            ),
            const SizedBox(height: 12),
            const _SimpleInfoCard(
              icon: Icons.article_outlined,
              title: 'Toxic Comment Detection',
              subtitle: 'Academic Research · NPPTBI-24',
              description:
              'Evaluated supervised machine learning algorithms and NLP '
                  'text-classification pipelines to identify toxic online '
                  'comments and analyze precision-recall trade-offs. '
                  'Presented the research at the National Conference on '
                  'Product, Process, Technology and Business in Innovation '
                  '(NPPTBI-24), Sai Vidya Institute of Technology.',
              tags: ['Python', 'NLP', 'Scikit-learn', 'Research'],
            ),
            const SizedBox(height: 12),
            const _SimpleInfoCard(
              icon: Icons.storefront_outlined,
              title: 'CHOPPACITY E-commerce Website',
              subtitle: 'Personal Website Project',
              description:
              'Created the initial website structure, product pages, '
                  'and online storefront using WordPress and WooCommerce. '
                  'Explored AI-assisted development workflows using '
                  'Antigravity and OpenCode.',
              tags: ['WordPress', 'WooCommerce', 'Elementor'],
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'EDUCATION', 'Academic Background'),
            const SizedBox(height: 16),
            const _SimpleInfoCard(
              icon: Icons.school_outlined,
              title: 'Bachelor of Engineering',
              subtitle: 'Computer Science & Engineering · 2020 – 2024',
              description:
              'Cambridge Institute of Technology, Bengaluru, India',
              tags: ['CGPA: 8.3'],
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'CERTIFICATIONS', 'Continuous Learning'),
            const SizedBox(height: 16),
            const _CertificationTile(
              title: 'Japanese Language Proficiency Test – N3',
              issuer: 'Japan Foundation · February 2026',
            ),
            const _CertificationTile(
              title: 'Japanese Language Proficiency Test – N4',
              issuer: 'Japan Foundation · September 2025',
            ),
            const _CertificationTile(
              title: 'Java Full Stack Developer Professional Course',
              issuer: 'JSpiders · July 2024',
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'TECHNICAL SKILLS', 'My Toolkit'),
            const SizedBox(height: 16),
            const _SkillGroup(
              title: 'Mobile & Application Development',
              skills: [
                'Flutter', 'Dart', 'Kotlin', 'Java', 'Jetpack Compose',
                'REST APIs', 'OpenCV', 'BLoC', 'Riverpod', 'Dio',
                'MVVM', 'Clean Architecture',
              ],
            ),
            const _SkillGroup(
              title: 'AI, Generative AI & Data Science',
              skills: [
                'Python', 'Machine Learning', 'Deep Learning', 'NLP',
                'LangChain', 'LangGraph', 'RAG', 'AI Agents',
                'Scikit-learn', 'Pandas', 'NumPy',
              ],
            ),
            const _SkillGroup(
              title: 'Backend & Databases',
              skills: [
                'FastAPI', 'SQLite', 'PostgreSQL', 'MySQL', 'SQL',
              ],
            ),
            const _SkillGroup(
              title: 'Tools & Web Technologies',
              skills: [
                'Git', 'GitHub', 'Android Studio', 'VS Code', 'IntelliJ IDEA',
                'Antigravity', 'OpenCode', 'Microsoft Excel',
                'HTML', 'CSS', 'JavaScript', 'WordPress', 'WooCommerce',
              ],
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'BEYOND WORK', 'Leadership & Activities'),
            const SizedBox(height: 16),
            const _SimpleInfoCard(
              icon: Icons.volunteer_activism_outlined,
              title: 'Leadership & Volunteering',
              subtitle: 'Rotary International Club of Bengaluru',
              description:
              'Member of the Board of Directors. Also volunteered at '
                  'NSS camps, public community events, and orphanages.',
            ),
            const SizedBox(height: 12),
            const _SimpleInfoCard(
              icon: Icons.emoji_events_outlined,
              title: 'Sports & Achievements',
              subtitle: 'Inter-collegiate and corporate tournaments',
              description:
              'Won multiple medals and received recognition in sports '
                  'and college cultural events, including Man of the Series '
                  '2025 and Best Bowler 2026.',
              tags: ['Man of the Series 2025', 'Best Bowler 2026'],
            ),
            const SizedBox(height: 32),

            _sectionHeading(context, 'LANGUAGES', 'Communication'),
            const SizedBox(height: 16),
            const _LanguageTile(language: 'Japanese', level: 'JLPT N3'),
            const _LanguageTile(language: 'English', level: 'Fluent'),
            const _LanguageTile(language: 'Hindi', level: 'Native'),
            const _LanguageTile(language: 'Punjabi', level: 'Native'),
            const _LanguageTile(language: 'Kannada', level: 'Conversational'),
            const SizedBox(height: 32),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 30,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Always curious. Always building.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'I enjoy exploring new technologies, solving problems, '
                        'writing lyrics, analyzing markets, and participating '
                        'in outdoor sports.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary,
            const Color(0xFF4338A8),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.person_outline_rounded,
            color: Colors.white,
            size: 34,
          ),
          const SizedBox(height: 18),
          Text(
            'Karan Chopra',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Bilingual Engineer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Mobile Application Development · AI & Machine Learning',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeaderTag('2 Years Experience'),
              _HeaderTag('JLPT N3'),
              _HeaderTag('B.E. Computer Science'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(
      BuildContext context,
      String eyebrow,
      String title,
      ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: theme.textTheme.labelMedium?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _HeaderTag extends StatelessWidget {
  const _HeaderTag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.title,
    required this.organization,
    required this.period,
    required this.location,
    required this.description,
    required this.tags,
    this.isFirst = false,
    this.isLast = false,
  });

  final String title;
  final String organization;
  final String period;
  final String location;
  final String description;
  final List<String> tags;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      period,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      organization,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      location,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: tags.map((tag) => _SmallTag(tag)).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceProject extends StatelessWidget {
  const _ExperienceProject({
    required this.title,
    required this.description,
    required this.details,
    required this.technologies,
  });

  final String title;
  final String description;
  final String details;
  final String technologies;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            technologies,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleInfoCard extends StatelessWidget {
  const _SimpleInfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    this.tags = const [],
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: colors.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            subtitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: tags.map((tag) => _SmallTag(tag)).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _CertificationTile extends StatelessWidget {
  const _CertificationTile({
    required this.title,
    required this.issuer,
  });

  final String title;
  final String issuer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_outlined,
            color: colors.primary,
            size: 21,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  issuer,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillGroup extends StatelessWidget {
  const _SkillGroup({
    required this.title,
    required this.skills,
  });

  final String title;
  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((skill) => _SmallTag(skill)).toList(),
          ),
        ],
      ),
    );
  }
}

class _SmallTag extends StatelessWidget {
  const _SmallTag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: colors.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.language,
    required this.level,
  });

  final String language;
  final String level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(Icons.language_rounded, color: colors.primary, size: 19),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              language,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            level,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
