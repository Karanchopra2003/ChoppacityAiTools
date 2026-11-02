import 'package:choppacity_ai_tools/core/router/app_routes.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'CHOPPACITY',
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHero(context),
            const SizedBox(height: 36),

            _buildAbout(context),
            const SizedBox(height: 36),

            _buildSectionHeading(
              context,
              eyebrow: 'MY EXPERTISE',
              title: 'Technologies I work with',
              subtitle:
                  'Tools and technologies I use to build applications and explore AI.',
            ),
            const SizedBox(height: 18),
            _buildExpertise(context),
            const SizedBox(height: 36),

            _buildSectionHeading(
              context,
              eyebrow: 'SELECTED WORK',
              title: 'Featured projects',
              subtitle: 'A selection of professional and personal projects.',
            ),
            const SizedBox(height: 18),
            _buildProjects(context),
            const SizedBox(height: 36),

            _buildAiTools(context),
            const SizedBox(height: 36),

            _buildConnect(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary,
            colors.primary.withValues(alpha: 0.82),
            const Color(0xFF4338A8),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.20),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeroLabel(icon: Icons.code_rounded, label: 'DEVELOPER PORTFOLIO'),
          const SizedBox(height: 28),
          const Text(
            'Hello, I’m',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 5),
          Text(
            'Karan Chopra',
            style: theme.textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Bilingual Engineer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Building mobile applications and exploring intelligent '
            'solutions through Artificial Intelligence and Machine Learning.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.88),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 22),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeroTag(label: 'Flutter & Android'),
              _HeroTag(label: 'AI / ML'),
              _HeroTag(label: 'JLPT N3'),
            ],
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.about),
                  icon: const Icon(Icons.person_outline_rounded),
                  label: const Text('About Me'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white70),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => context.push(AppRoutes.projects),
                  icon: const Icon(Icons.folder_open_rounded),
                  label: const Text('Projects'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAbout(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          context,
          eyebrow: 'ABOUT ME',
          title: 'Building today, learning for tomorrow.',
        ),
        const SizedBox(height: 12),
        Text(
          'I’m a Bilingual Engineer with 2 years of experience in mobile '
          'application development. My work involves building and maintaining '
          'applications using Flutter and native Android technologies. '
          'Alongside mobile engineering, I’m expanding my expertise in '
          'Artificial Intelligence, Machine Learning, and Generative AI.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _InfoChip(icon: Icons.work_outline, label: '2 Years Experience'),
            _InfoChip(icon: Icons.language, label: 'JLPT N3 Certified'),
            _InfoChip(
              icon: Icons.school_outlined,
              label: 'BE Computer Science',
            ),
          ],
        ),
        const SizedBox(height: 14),
        TextButton.icon(
          onPressed: () => context.push(AppRoutes.about),
          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
          label: const Text('Explore my journey'),
        ),
      ],
    );
  }

  Widget _buildExpertise(BuildContext context) {
    return Column(
      children: const [
        _ExpertiseCard(
          icon: Icons.phone_android_rounded,
          title: 'Mobile Development',
          description: 'Flutter, Dart, Kotlin, Java, Jetpack Compose',
          tags: ['Riverpod', 'BLoC', 'MVVM', 'Clean Architecture'],
        ),
        SizedBox(height: 12),
        _ExpertiseCard(
          icon: Icons.psychology_outlined,
          title: 'AI, ML & Data Science',
          description: 'Python, Machine Learning, Deep Learning, NLP',
          tags: ['LangChain', 'LangGraph', 'RAG', 'AI Agents'],
        ),
        SizedBox(height: 12),
        _ExpertiseCard(
          icon: Icons.storage_rounded,
          title: 'Backend & Databases',
          description: 'FastAPI, REST APIs, SQL',
          tags: ['SQLite', 'PostgreSQL', 'MySQL', 'Firebase'],
        ),
        SizedBox(height: 12),
        _ExpertiseCard(
          icon: Icons.developer_mode_rounded,
          title: 'Development Tools',
          description: 'Git, GitHub, Android Studio, VS Code, IntelliJ IDEA',
          tags: ['OpenCV', 'Antigravity', 'OpenCode'],
        ),
      ],
    );
  }

  Widget _buildProjects(BuildContext context) {
    return Column(
      children: [
        _ProjectCard(
          category: 'PROFESSIONAL PROJECT',
          title: 'Smart Manufacturing & QC',
          description:
              'Digital shop-floor quality control application replacing '
              'manual paper-based control cards across 15+ modules.',
          technologies: 'Flutter · Kotlin · Riverpod · REST APIs',
          icon: Icons.precision_manufacturing_outlined,
        ),
        const SizedBox(height: 12),
        _ProjectCard(
          category: 'PROFESSIONAL PROJECT',
          title: 'Image-Based Measurement App',
          description:
              'Android application using camera calibration and computer '
              'vision techniques for real-world object measurement.',
          technologies: 'Kotlin · Jetpack Compose · CameraX · OpenCV',
          icon: Icons.center_focus_strong_rounded,
        ),
        const SizedBox(height: 12),
        _ProjectCard(
          category: 'PROFESSIONAL PROJECT',
          title: 'Tourism Guide Applications',
          description:
              'Maintained native Android applications and developed a '
              'shared Flutter codebase for multiple city-specific apps.',
          technologies: 'Flutter · Kotlin · Java',
          icon: Icons.travel_explore_rounded,
        ),
        const SizedBox(height: 12),
        _ProjectCard(
          category: 'PERSONAL PROJECT',
          title: 'CHOPPACITY AI',
          description:
              'A multi-modal AI platform combining image classification, '
              'machine learning utilities, RAG, and agentic workflows.',
          technologies: 'Python · Deep Learning · LangChain · LangGraph',
          icon: Icons.smart_toy_outlined,
        ),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => context.push(AppRoutes.projects),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: const Text('View all projects'),
          ),
        ),
      ],
    );
  }

  Widget _buildAiTools(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.primary.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome_rounded, color: colors.primary, size: 30),
          const SizedBox(height: 14),
          Text(
            'CHOPPACITY AI TOOLS',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Explore AI in action.',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Text(
            'Explore practical AI experiments, machine learning models, '
            'and intelligent tools through interactive demonstrations. '
            'See how different inputs are processed and how models produce results.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => context.go(AppRoutes.aiTools),
            icon: const Icon(Icons.explore_outlined),
            label: const Text('Explore AI Tools'),
          ),
        ],
      ),
    );
  }

  Widget _buildConnect(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          context,
          eyebrow: 'GET IN TOUCH',
          title: 'Let’s connect.',
          subtitle: 'Find me online and explore more of my work.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _ConnectChip(
              icon: Icons.code_rounded,
              label: 'GitHub',
              onTap: () async {
                final uri = Uri.parse('https://github.com/Karanchopra2003');
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
            ),
            _ConnectChip(
              icon: Icons.work_outline_rounded,
              label: 'LinkedIn',
              onTap: () async {
                final uri = Uri.parse(
                  'https://www.linkedin.com/in/karan-chopra-2330b8221/',
                );
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
            ),
            _ConnectChip(
              icon: Icons.description_outlined,
              label: 'Resume',
              onTap: () => context.push(AppRoutes.resume),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Center(
          child: Text(
            'Built with curiosity and a passion for learning.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeading(
    BuildContext context, {
    required String eyebrow,
    required String title,
    String? subtitle,
  }) {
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
            letterSpacing: -0.3,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 7),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}

class _HeroLabel extends StatelessWidget {
  const _HeroLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.white),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroTag extends StatelessWidget {
  const _HeroTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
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

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colors.primary),
          const SizedBox(width: 7),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ExpertiseCard extends StatelessWidget {
  const _ExpertiseCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.tags,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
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
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary),
              ),
              const SizedBox(width: 12),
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
          const SizedBox(height: 12),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tag,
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

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.category,
    required this.title,
    required this.description,
    required this.technologies,
    required this.icon,
  });

  final String category;
  final String title;
  final String description;
  final String technologies;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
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
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.7,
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
            ],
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
          Text(
            technologies,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectChip extends StatelessWidget {
  const _ConnectChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ActionChip(
      avatar: Icon(icon, size: 17, color: colors.primary),
      label: Text(label),
      onPressed: onTap,
    );
  }
}
