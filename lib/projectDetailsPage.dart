import 'dart:async';
import 'package:flutter/material.dart';

/* ===== THEME ===== */
const Color bgPrimary = Color(0xFF0B0B0E);
const Color textSecondary = Color(0xFFB3B3B3);
const Color accentPrimary = Color(0xFF7C7CFF);
const Color cardBg = Color(0xFF14141A);

class ProjectDetailsPage extends StatelessWidget {
  final Map<String, dynamic> project;
  const ProjectDetailsPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: bgPrimary,
      appBar: AppBar(
        backgroundColor: bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(project['title']),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 24 : 80,
          vertical: 40,
        ),
        child: isMobile
            ? _MobileLayout(project: project)
            : _DesktopLayout(project: project),
      ),
    );
  }
}

/* ================= LAYOUTS ================= */

class _DesktopLayout extends StatelessWidget {
  final Map<String, dynamic> project;
  const _DesktopLayout({required this.project});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: _DetailsSection(project: project)),
        const SizedBox(width: 60),
        Expanded(
          flex: 2,
          child: _MacScreenshotWidget(
            screenshots: project['screenshots'] ?? [],
          ),
        ),
      ],
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Map<String, dynamic> project;
  const _MobileLayout({required this.project});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MacScreenshotWidget(
          screenshots: project['screenshots'] ?? [],
          isMobile: true,
        ),
        const SizedBox(height: 40),
        _DetailsSection(project: project),
      ],
    );
  }
}

/* ================= DETAILS ================= */

class _DetailsSection extends StatelessWidget {
  final Map<String, dynamic> project;
  const _DetailsSection({required this.project});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          project['title'],
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          project['desc'],
          style: const TextStyle(
            color: textSecondary,
            height: 1.7,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 40),
        _SectionCard(
          title: 'Key Features',
          child: Column(
            children: (project['features'] as List<String>)
                .map(
                  (f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ',
                        style: TextStyle(color: accentPrimary)),
                    Expanded(
                      child: Text(
                        f,
                        style: const TextStyle(
                          color: textSecondary,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
                .toList(),
          ),
        ),
        const SizedBox(height: 32),
        _SectionCard(
          title: 'Tech Stack',
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: (project['tech'] as List<String>)
                .map(
                  (t) => Chip(
                label: Text(t),
                backgroundColor: cardBg,
                side: BorderSide(
                    color: accentPrimary.withOpacity(0.35)),
              ),
            )
                .toList(),
          ),
        ),
      ],
    );
  }
}

/* ================= SECTION CARD ================= */

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: accentPrimary.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/* ================= SCREENSHOT CAROUSEL ================= */

class _MacScreenshotWidget extends StatefulWidget {
  final List<String> screenshots;
  final bool isMobile;

  const _MacScreenshotWidget({
    required this.screenshots,
    this.isMobile = false,
  });

  @override
  State<_MacScreenshotWidget> createState() => _MacScreenshotWidgetState();
}

class _MacScreenshotWidgetState extends State<_MacScreenshotWidget> {
  late final PageController _controller;
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted || widget.screenshots.isEmpty) return;
      _index = (_index + 1) % widget.screenshots.length;
      _controller.animateToPage(
        _index,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.isMobile ? 360 : 520,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accentPrimary.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.screenshots.length,
        itemBuilder: (_, i) => ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            widget.screenshots[i],
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
