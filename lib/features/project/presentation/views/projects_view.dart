
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'My Projects'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIntro(context),
            const SizedBox(height: 32),

            _sectionHeading(
              context,
              'INDUSTRY EXPERIENCE',
              'Professional Projects',
              'Applications and solutions I contributed to during my work at Nichi-In Software Solutions.',
            ),
            const SizedBox(height: 18),

            const _ProjectCard(
              number: '01',
              icon: Icons.precision_manufacturing_outlined,
              title: 'Smart Manufacturing & Quality Control',
              category: 'Mobile Application · Enterprise',
              overview:
              'A digital shop-floor quality control application designed '
                  'to replace manual paper-based control cards across more '
                  'than 15 industrial modules.',
              contribution:
              'Contributed to application development across modules '
                  'including Work Orders, Jig Setup, Production, QC Verification, '
                  'and Patrol. Implemented modular application architecture, '
                  'role-based dashboards, REST API integration, and offline '
                  'data synchronization.',
              technologies: [
                'Flutter',
                'Kotlin',
                'Riverpod',
                'Clean Architecture',
                'MVVM',
                'REST APIs',
              ],
            ),
            const _ProjectCard(
              number: '02',
              icon: Icons.center_focus_strong_rounded,
              title: 'Image-Based Measurement Application',
              category: 'Android · Computer Vision',
              overview:
              'An Android application for image-based object measurement '
                  'and real-world dimension estimation.',
              contribution:
              'Developed using Kotlin and Jetpack Compose with CameraX '
                  'and OpenCV. Implemented camera calibration using ArUco '
                  'markers to improve measurement accuracy.',
              technologies: [
                'Kotlin',
                'Jetpack Compose',
                'CameraX',
                'OpenCV',
                'ArUco',
              ],
            ),
            const _ProjectCard(
              number: '03',
              icon: Icons.school_outlined,
              title: 'School Management System Migration',
              category: 'Mobile Application · Migration',
              overview:
              'Migration of a six-year-old legacy Android/iOS application '
                  'to a newer Flutter SDK version.',
              contribution:
              'Upgraded deprecated plugins, refactored routing architecture, '
                  'integrated Firebase Crashlytics, and resolved cross-platform '
                  'compatibility issues.',
              technologies: [
                'Flutter',
                'Dart',
                'Firebase Crashlytics',
              ],
            ),
            const _ProjectCard(
              number: '04',
              icon: Icons.qr_code_scanner_rounded,
              title: 'Event Attendance & Check-In',
              category: 'Mobile Application · Event Technology',
              overview:
              'An event check-in application for attendee ticket validation '
                  'and badge generation.',
              contribution:
              'Developed QR/barcode scanning and validation, integrated '
                  'hardware printing for attendee QR badges, and connected '
                  'live REST API backend synchronization.',
              technologies: [
                'Flutter',
                'REST APIs',
                'QR / Barcode',
                'Printer Integration',
              ],
            ),
            const _ProjectCard(
              number: '05',
              icon: Icons.travel_explore_rounded,
              title: 'Tourism Guide Applications',
              category: 'Mobile Application · Multi-city',
              overview:
              'Maintenance of native Android tourism apps and development '
                  'of a shared Flutter application for multiple cities.',
              contribution:
              'Maintained legacy Kotlin applications by troubleshooting '
                  'crashes and runtime issues. Developed a reusable Flutter '
                  'codebase with modular UI components for Gose, Nara, and '
                  'Kashiba, reducing duplicated functionality.',
              technologies: [
                'Flutter',
                'Kotlin',
                'Java',
                'Reusable UI',
              ],
            ),
            const _ProjectCard(
              number: '06',
              icon: Icons.record_voice_over_outlined,
              title: 'AI Assistant & On-Device Speech',
              category: 'Mobile Application · Speech Processing',
              overview:
              'A bilingual English/Japanese speech processing application '
                  'with offline speech and assistant workflows.',
              contribution:
              'Worked on local SQLite schemas, SQL queries, and data '
                  'migration pipelines for offline prompts, rule workflows, '
                  'and user data imports. Worked with Picovoice Leopard, '
                  'Cheetah, Falcon speaker diarization, and asynchronous '
                  'PCM audio handling.',
              technologies: [
                'Flutter',
                'SQL',
                'SQLite',
                'Picovoice SDK',
                'STT / TTS',
              ],
            ),
            const _ProjectCard(
              number: '07',
              icon: Icons.design_services_outlined,
              title: 'Product Design & Personalization Platform',
              category: 'Mobile Application · E-commerce',
              overview:
              'A merchandise customization platform for selecting designs '
                  'and personalizing printing options for products such as mugs and bags.',
              contribution:
              'Developed responsive UI screens, integrated REST APIs, '
                  'resolved UI/UX issues, and configured Google Analytics '
                  'and Firebase tracking during the initial development phase.',
              technologies: [
                'Flutter',
                'Dart',
                'Firebase',
                'REST APIs',
                'Google Analytics',
              ],
            ),

            const SizedBox(height: 36),

            _sectionHeading(
              context,
              'INDEPENDENT WORK',
              'Personal & Academic Projects',
              'Projects and experiments developed outside my professional assignments.',
            ),
            const SizedBox(height: 18),

            const _ProjectCard(
              number: '08',
              icon: Icons.smart_toy_outlined,
              title: 'CHOPPACITY AI',
              category: 'Personal Project · Multi-Modal AI',
              overview:
              'A modular AI platform combining computer vision, machine '
                  'learning utilities, document Q&A, and agentic workflows.',
              contribution:
              'Integrated a 101-class Food Image Classifier and supervised '
                  'ML/NLP utilities. Designed a Retrieval-Augmented Generation '
                  'document Q&A pipeline and a stateful agentic router using '
                  'LangChain and LangGraph to orchestrate tool-calling workflows.',
              technologies: [
                'Python',
                'Deep Learning',
                'Pandas',
                'NumPy',
                'LangChain',
                'LangGraph',
                'RAG',
              ],
            ),
            const _ProjectCard(
              number: '09',
              icon: Icons.article_outlined,
              title: 'Toxic Comment Detection & Classification',
              category: 'Academic Research · NLP',
              overview:
              'A machine learning and NLP research project for identifying '
                  'and categorizing toxic online comments.',
              contribution:
              'Evaluated supervised machine learning algorithms and text '
                  'classification pipelines, analyzing precision-recall '
                  'trade-offs across multiple models. Presented the research '
                  'at NPPTBI-24 at Sai Vidya Institute of Technology.',
              technologies: [
                'Python',
                'NLP',
                'Scikit-learn',
                'Pandas',
                'Machine Learning',
              ],
            ),
            const _ProjectCard(
              number: '10',
              icon: Icons.storefront_outlined,
              title: 'CHOPPACITY E-commerce Website',
              category: 'Personal Project · Web Development',
              overview:
              'An initial personal online storefront with website structure '
                  'and product pages.',
              contribution:
              'Built the initial website using WordPress, WooCommerce, '
                  'and Elementor. Explored AI-assisted website development '
                  'workflows using Antigravity and OpenCode for setup, design, '
                  'and configuration.',
              technologies: [
                'WordPress',
                'WooCommerce',
                'Elementor',
                'Antigravity',
                'OpenCode',
              ],
            ),

            const SizedBox(height: 28),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIntro(BuildContext context) {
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
            Icons.folder_special_outlined,
            color: Colors.white,
            size: 32,
          ),
          const SizedBox(height: 16),
          Text(
            'Things I’ve built.',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            'A collection of professional applications, personal projects, '
                'and academic work reflecting my journey across mobile development '
                'and Artificial Intelligence.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.88),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 18),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeaderTag('10 Projects'),
              _HeaderTag('Mobile Development'),
              _HeaderTag('AI & ML'),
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
      String description,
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
        const SizedBox(height: 7),
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(
            Icons.rocket_launch_outlined,
            size: 30,
            color: colors.primary,
          ),
          const SizedBox(height: 10),
          Text(
            'More ideas. More things to build.',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'I’m continuously learning and exploring new technologies '
                'to turn ideas into practical solutions.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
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

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.category,
    required this.overview,
    required this.contribution,
    required this.technologies,
  });

  final String number;
  final IconData icon;
  final String title;
  final String category;
  final String overview;
  final String contribution;
  final List<String> technologies;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                number,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            'OVERVIEW',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            overview,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 14),
          Text(
            'MY CONTRIBUTION',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            contribution,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'TECHNOLOGIES',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: technologies.map((technology) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  technology,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
