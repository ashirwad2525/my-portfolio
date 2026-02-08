import 'package:flutter/material.dart';
import 'package:myportfolio/projectDetailsPage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'widgets/animated_section_title.dart';

void main() {
  runApp(const MyPortfolioApp());
}

Future<void> launchLink(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

/* ================= THEME ================= */

const Color bgPrimary = Color(0xFF0B0B0E);
const Color textPrimary = Colors.white;
const Color textSecondary = Color(0xFFB3B3B3);
const Color accentPrimary = Color(0xFF7C7CFF);
const Color cardBg = Color(0xFF14141A);

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ashirwad Kathavate',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgPrimary,
        fontFamily: 'Poppins',
      ),
      home: const PortfolioHomePage(),
    );
  }
}

/* ================= HOME ================= */

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  final GlobalKey workKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide =
        Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(_fade);
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  radius: 1.2,
                  center: Alignment.topRight,
                  colors: [
                    accentPrimary.withOpacity(0.12),
                    bgPrimary,
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80),
                    child: FadeTransition(
                      opacity: _fade,
                      child: SlideTransition(
                        position: _slide,
                        child: isMobile
                            ? _MobileHero(workKey: workKey)
                            : _DesktopHero(workKey: workKey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 80),
                SelectedWorkSection(key: workKey),

                const SizedBox(height: 70),
                const TechStackSection(),

                const SizedBox(height: 5),
                const EducationSection(),

                const SizedBox(height: 20),
                const CertificationsSection(),

                const SizedBox(height: 20),
                const CurrentlyBuildingSection(),

                const SizedBox(height: 20),
                const SocialConnectSection(),


                const SizedBox(height: 120),
                const Footer(),



              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= HERO ================= */

class _DesktopHero extends StatelessWidget {
  final GlobalKey workKey;
  const _DesktopHero({required this.workKey});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Ashirwad Kathavate',
                style: TextStyle(
                  fontSize: 76,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                  letterSpacing: -0.5,

                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'I build real-world Flutter apps with clean UX, RESTful APIs & production-ready architecture',
                style: TextStyle(fontSize: 17,
                  height: 1.6,
                  color: textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              Container(width: 48, height: 2, color: accentPrimary),
              const SizedBox(height: 40),
              _PrimaryCTA(
                text: 'View Selected Work',
                onTap: () {
                  Scrollable.ensureVisible(
                    workKey.currentContext!,
                    duration: const Duration(milliseconds: 700),
                  );
                },
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () async {
                  await launchLink('assets/resume/Ashirwad_Kathavate_Resume.pdf');
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                child: const Text(
                  'Download Resume',
                  style: TextStyle(
                    color: accentPrimary,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ),


            ],
          ),
        ),
        const SizedBox(width: 60),
        const Expanded(flex: 2, child: TerminalQuote()),
      ],
    );
  }
}

class _MobileHero extends StatelessWidget {
  final GlobalKey workKey;
  const _MobileHero({required this.workKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Ashirwad Kathavate',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'I build real-world Flutter apps with clean UX, RESTful APIs & production-ready architecture',
          textAlign: TextAlign.center,
          style: TextStyle(color: textSecondary),
        ),
        const SizedBox(height: 30),
        _PrimaryCTA(
          text: 'View Selected Work',
          onTap: () {
            Scrollable.ensureVisible(
              workKey.currentContext!,
              duration: const Duration(milliseconds: 700),
            );
          },
        ),
      ],
    );
  }
}

/* ================= TERMINAL ================= */

class TerminalQuote extends StatefulWidget {
  const TerminalQuote({super.key});

  @override
  State<TerminalQuote> createState() => _TerminalQuoteState();
}

class _TerminalQuoteState extends State<TerminalQuote> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedScale(
        scale: hover ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 220),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 320,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: accentPrimary.withOpacity(hover ? 0.6 : 0.25),
            ),
            boxShadow: [
              BoxShadow(
                color: accentPrimary.withOpacity(hover ? 0.45 : 0.25),
                blurRadius: hover ? 40 : 20,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Row(
                children: [
                  _Dot(Colors.redAccent),
                  SizedBox(width: 6),
                  _Dot(Colors.amber),
                  SizedBox(width: 6),
                  _Dot(Colors.green),
                ],
              ),
              SizedBox(height: 24),
              Text(r'$ find ~/life -name "balance"', style: _terminalStyle),
              SizedBox(height: 14),
              Text('> Searching...', style: _terminalMuted),
              SizedBox(height: 14),
              Text('> Result: Still compiling...', style: _terminalError),
              SizedBox(height: 18),
              Text('> Meanwhile, shipping production apps.',
                  style: _terminalSuccess),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot(this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

const TextStyle _terminalStyle =
TextStyle(fontFamily: 'monospace', fontSize: 14, color: Colors.white);
const TextStyle _terminalMuted =
TextStyle(fontFamily: 'monospace', fontSize: 14, color: Color(0xFF9CDCFE));
const TextStyle _terminalError =
TextStyle(fontFamily: 'monospace', fontSize: 14, color: Color(0xFFFF6B6B));
const TextStyle _terminalSuccess =
TextStyle(fontFamily: 'monospace', fontSize: 14, color: Color(0xFF6EE7B7));

/* ================= WORK ================= */

class SelectedWorkSection extends StatelessWidget {
  const SelectedWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 1 : 3,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: 0.78,
        ),
        itemCount: projects.length,
        itemBuilder: (_, i) => ProjectCard(projects[i]),
      ),
    );
  }
}

/* ================= PROJECT CARD ================= */
class ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  const ProjectCard(this.project, {super.key});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProjectDetailsPage(project: project),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: cardBg,
            border: Border.all(
              color: accentPrimary.withOpacity(hover ? 0.6 : 0.25),
            ),
            boxShadow: hover
                ? [
              BoxShadow(
                color: accentPrimary.withOpacity(0.25),
                blurRadius: 28,
                offset: const Offset(0, 18),
              ),
            ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project['title'],
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                project['shortDesc'],
                style: const TextStyle(
                  color: textSecondary,
                  height: 1.6,
                ),
              ),
              const Spacer(),
              Wrap(
                spacing: 7,
                children: (project['tech'] as List<String>)
                    .map(
                      (t) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: accentPrimary.withOpacity(0.35),
                      ),
                    ),
                    child: Text(
                      t,
                      style: const TextStyle(
                        fontSize: 12,
                        color: accentPrimary,
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/* ================= SOCIAL CONNECT ================= */

class SocialConnectSection extends StatelessWidget {
  const SocialConnectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Let’s Connect',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Open to internships, full-time roles, collaborations, and serious projects.',
            style: TextStyle(color: textSecondary),
          ),
          const SizedBox(height: 40),

          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _SocialCard(
                title: 'GitHub',
                subtitle: 'Code, projects & architecture',
                icon: Icons.code,
                url: 'https://github.com/ashirwad2525',
              ),
              _SocialCard(
                title: 'LinkedIn',
                subtitle: 'Professional profile',
                icon: Icons.work_outline,
                url: 'https://www.linkedin.com/in/ashirwad-kathavate/',
              ),
              _SocialCard(
                title: 'Email',
                subtitle: 'Let’s talk directly',
                icon: Icons.mail_outline,
                url: 'mailto:ashirwadkathavate25@gmail.com',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String url;

  const _SocialCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.url,
  });

  @override
  State<_SocialCard> createState() => _SocialCardState();
}

class _SocialCardState extends State<_SocialCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: () => launchLink(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 280,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: accentPrimary.withOpacity(hover ? 0.6 : 0.25),
            ),
            boxShadow: hover
                ? [
              BoxShadow(
                color: accentPrimary.withOpacity(0.35),
                blurRadius: 30,
                offset: const Offset(0, 16),
              ),
            ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                widget.icon,
                color: accentPrimary,
                size: 28,
              ),
              const SizedBox(height: 20),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.subtitle,
                style: const TextStyle(color: textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= EDUCATION ================= */

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Education',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
          SizedBox(height: 40),

          _EducationRow(
            title: 'Bachelor of Engineering – Computer Engineering',
            institute:
            'Vidyavardhini’s College of Engineering & Technology',
            meta: '2021 – 2025',
          ),

          SizedBox(height: 28),

          _EducationRow(
            title: 'Higher Secondary Certificate (Science)',
            institute: 'Annasaheb Vartak College, Vasai',
            meta: '90% • 2021',
          ),
        ],
      ),
    );
  }
}
class _EducationRow extends StatelessWidget {
  final String title;
  final String institute;
  final String meta;

  const _EducationRow({
    required this.title,
    required this.institute,
    required this.meta,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline dot
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: accentPrimary,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 20),

        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                institute,
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                meta,
                style: const TextStyle(
                  color: accentPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class _EducationCard extends StatelessWidget {
  final String title;
  final String institute;
  final String year;

  const _EducationCard({
    required this.title,
    required this.institute,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: accentPrimary.withOpacity(0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            institute,
            style: const TextStyle(color: textSecondary),
          ),
          const SizedBox(height: 6),
          Text(
            year,
            style: const TextStyle(
              color: accentPrimary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
/* ================= CERTIFICATIONS ================= */

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Certifications & Achievements',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 40),

          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: const [
              _CertChip('🏆 1st Place – National Level Product Showcase (VCET)'),
              _CertChip('📜 Google UI/UX Design Certification'),
              _CertChip('📜 SEBI Investor Certification'),
              _CertChip('🤖 AI & Machine Learning Project Experience'),
              _CertChip('🎭 3+ Years in Technical & Cultural Committees'),
            ],
          ),
        ],
      ),
    );
  }
}

class _CertChip extends StatelessWidget {
  final String text;
  const _CertChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accentPrimary.withOpacity(0.25),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(height: 1.5),
      ),
    );
  }
}


/* ================= CTA ================= */

class _PrimaryCTA extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _PrimaryCTA({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: accentPrimary.withOpacity(0.18),
          border: Border.all(color: accentPrimary),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: accentPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/* ================= FOOTER ================= */

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Text(
        '© ${DateTime.now().year} Ashirwad Kathavate',
        style: const TextStyle(color: textSecondary),
      ),
    );
  }
}
/* ================= TECH STACK SECTION ================= */
Widget techChip(
    String text, {
      bool primary = false,
    }) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: primary ? 18 : 14,
      vertical: primary ? 10 : 8,
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: primary
          ? accentPrimary.withOpacity(0.15)
          : Colors.transparent,
      border: Border.all(
        color: accentPrimary.withOpacity(primary ? 0.9 : 0.35),
      ),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: primary ? 14 : 12,
        fontWeight: primary ? FontWeight.w600 : FontWeight.w400,
        color: accentPrimary,
        letterSpacing: 0.2,
      ),
    ),
  );
}
// ⬇️ place it HERE (just before TechStackSection)

class _TechSquareCard extends StatefulWidget {
  final Map<String, String> data;
  const _TechSquareCard({required this.data});

  @override
  State<_TechSquareCard> createState() => _TechSquareCardState();
}

class _TechSquareCardState extends State<_TechSquareCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: accentPrimary.withOpacity(hover ? 0.6 : 0.25),
          ),
          boxShadow: hover
              ? [
            BoxShadow(
              color: accentPrimary.withOpacity(0.35),
              blurRadius: 24,
              offset: const Offset(0, 14),
            ),
          ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              widget.data['icon']!,
              height: 34,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 12),
            Text(
              widget.data['name']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tech Stack',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Tools and technologies I use to build production-grade applications.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 15,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 40),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 3 : 6,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 1,
            ),
            itemCount: techStack.length,
            itemBuilder: (_, i) =>
                _TechSquareCard(data: techStack[i]),
          ),
        ],
      ),
    );
  }
}

/* ================= SINGLE TECH ITEM ================= */

class _TechItem extends StatefulWidget {
  final Map<String, String> data;
  const _TechItem({required this.data});

  @override
  State<_TechItem> createState() => _TechItemState();
}

class _TechItemState extends State<_TechItem> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedScale(
        scale: hover ? 1.08 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: accentPrimary.withOpacity(hover ? 0.6 : 0.25),
            ),
            boxShadow: hover
                ? [
              BoxShadow(
                color: accentPrimary.withOpacity(0.35),
                blurRadius: 30,
                offset: const Offset(0, 16),
              ),
            ]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                widget.data['icon']!,
                height: 42,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 12),
              Text(
                widget.data['name']!,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= CURRENTLY BUILDING ================= */

class CurrentlyBuildingSection extends StatelessWidget {
  const CurrentlyBuildingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 100,
      ),
      child: Container(
        padding: const EdgeInsets.all(36),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            colors: [
              accentPrimary.withOpacity(0.18),
              cardBg,
            ],
          ),
          border: Border.all(
            color: accentPrimary.withOpacity(0.4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'What I’m Building Right Now',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'I’m currently building a full-scale Flutter application with a proper backend, RESTful APIs, authentication, and a highly interactive UI.\n\n'
                  'The focus is on real-world architecture, scalability, and clean UX — not just demos.',
              style: TextStyle(
                color: textSecondary,
                fontSize: 16,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/* ================= DATA ================= */
final List<Map<String, String>> techStack = [
  {
    'name': 'Flutter',
    'icon': 'assets/images/tech/flutter.png',
  },
  {
    'name': 'Firebase',
    'icon': 'assets/images/tech/firebase.png',
  },
  {
    'name': 'React',
    'icon': 'assets/images/tech/react.png',
  },
  {
    'name': 'Node.js',
    'icon': 'assets/images/tech/node.png',
  },
  {
    'name': 'Android Studio',
    'icon': 'assets/images/tech/android.png',
  },
  {
    'name': 'Dart',
    'icon': 'assets/images/tech/dart.png',
  },
];


final List<Map<String, dynamic>> projects = [
  {
    'title': 'BurnRate AI',
    'shortDesc':
    'A smart expense tracker that predicts your financial burn rate and risk of going broke.',
    'desc':
    'BurnRate AI is an intelligent expense tracking application that helps users understand how fast they are spending money and predicts when they may run out of funds.\n\n'
        'The app focuses on real-time financial awareness using daily burn rate calculation, risk alerts, spending trends, and a clean, data-driven user experience.',
    'features': [
      'Daily burn rate calculation',
      'Predicted broke date based on spending behavior',
      'Risk alerts with visual indicators',
      'Spending trend analysis with charts',
      'Clean and intuitive UX for quick insights',
    ],
    'tech': [
      'Flutter',
      'REST APIs',
      'Firebase'

    ],
    'role': 'Flutter Developer',
    'screenshots': [
      'assets/images/apps/burn1.png',
      'assets/images/apps/burn2.png',
      'assets/images/apps/burn3.png',
      'assets/images/apps/burn4.png',
    ],
    'play': null,
    'appstore': null,
  },


  // 🔹 PROJECT 2

  {
    'title': 'TIMEX : Time Management App',
    'shortDesc': 'A focused time management app to plan tasks, track progress, and stay productive.',
    'desc':
    'Timex is a productivity-focused time management app built to help users plan tasks, manage priorities, and make better use of their time.\n\n'
        'Timex is a productivity-focused time management app built to help users plan tasks, manage priorities, and make better use of their time.',
    'features': [
      'Task creation & scheduling',
      'Daily and weekly planning',
      'Priority-based task management',
      'Simple progress tracking',
    ],
    'tech': ['Flutter', 'Hive', 'Charts'],
    'role': 'Flutter Developer',
    'screenshots': [
      'assets/images/apps/time1.jpg',
      'assets/images/apps/time2.jpg',
      'assets/images/apps/time3.jpg',
    ],
    'play': null,
    'appstore': null,
  },

  // 🔹 PROJECT 3
  {
    'title': 'AI Expense Tracker',
    'shortDesc': 'An intuitive expense tracking app with smart categorization and clear financial insights.',
    'desc':
    'Smart Expense Tracker is designed to help users record daily expenses, automatically organize them into categories, and understand spending patterns through simple visual insights.\n\n'
        'The app focuses on clean UX, offline-first storage, and meaningful summaries that help users build better financial habits.',
    'features': [
      'Posture & body language analysis',
      'Eye contact detection',
      'Confidence scoring',
      'Detailed visual feedback',
    ],
    'tech': ['Flutter', 'AI', 'Supabase'],
    'role': 'Flutter & AI Developer',
    'screenshots': [
      'assets/images/apps/expense1.jpg',
      'assets/images/apps/expense2.jpg',
      'assets/images/apps/expense3.jpg',
      'assets/images/apps/expense4.jpg',
    ],
    'play': null,
    'appstore': null,
  },

];


