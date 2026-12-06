import 'dart:ui';

import 'package:flutter/material.dart';

import '../../app/theme/learnexpo_theme.dart';
import '../../core/models/pillar.dart';
import '../../core/widgets/visual_primitives.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key, required this.onToggleTheme}) : super(key: key);

  final VoidCallback onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _pillarsKey = GlobalKey();
  final GlobalKey _journeyKey = GlobalKey();
  final GlobalKey _impactKey = GlobalKey();
  final GlobalKey _communityKey = GlobalKey();

  void _goTo(GlobalKey key) {
    final BuildContext? target = key.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: <Widget>[
          CustomScrollView(
            slivers: <Widget>[
              SliverToBoxAdapter(
                key: _homeKey,
                child: _Hero(
                  onExplore: () => _goTo(_pillarsKey),
                  onJoin: () => _goTo(_communityKey),
                ),
              ),
              const SliverToBoxAdapter(child: _ProgressSection()),
              const SliverToBoxAdapter(child: _ChallengeSection()),
              const SliverToBoxAdapter(child: _TurningPointSection()),
              SliverToBoxAdapter(
                key: _pillarsKey,
                child: const _PillarsSection(),
              ),
              SliverToBoxAdapter(
                key: _journeyKey,
                child: const _JourneySection(),
              ),
              const SliverToBoxAdapter(child: _DashboardSection()),
              const SliverToBoxAdapter(child: _PossibilitySection()),
              const SliverToBoxAdapter(child: _WisdomSection()),
              SliverToBoxAdapter(
                key: _impactKey,
                child: const _ImpactSection(),
              ),
              SliverToBoxAdapter(
                key: _communityKey,
                child: const _CommunitySection(),
              ),
              const SliverToBoxAdapter(child: _FutureSection()),
              const SliverToBoxAdapter(child: _Footer()),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _TopNavigation(
              dark: dark,
              onNavigate: _goTo,
              homeKey: _homeKey,
              pillarsKey: _pillarsKey,
              journeyKey: _journeyKey,
              impactKey: _impactKey,
              communityKey: _communityKey,
              onTheme: widget.onToggleTheme,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopNavigation extends StatelessWidget {
  const _TopNavigation({
    Key? key,
    required this.dark,
    required this.onNavigate,
    required this.homeKey,
    required this.pillarsKey,
    required this.journeyKey,
    required this.impactKey,
    required this.communityKey,
    required this.onTheme,
  }) : super(key: key);

  final bool dark;
  final void Function(GlobalKey) onNavigate;
  final GlobalKey homeKey;
  final GlobalKey pillarsKey;
  final GlobalKey journeyKey;
  final GlobalKey impactKey;
  final GlobalKey communityKey;
  final VoidCallback onTheme;

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width >= 980;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: dark
                        ? const Color(0xFF0B1020).withOpacity(.68)
                        : Colors.white.withOpacity(.72),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: dark
                          ? Colors.white.withOpacity(.12)
                          : Colors.black.withOpacity(.07),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Colors.black.withOpacity(.08),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: <Widget>[
                      _BrandMark(onTap: () => onNavigate(homeKey)),
                      const Spacer(),
                      if (wide) ...<Widget>[
                        _NavLink('Pillars', () => onNavigate(pillarsKey)),
                        _NavLink('Journey', () => onNavigate(journeyKey)),
                        _NavLink('Impact', () => onNavigate(impactKey)),
                        _NavLink('Community', () => onNavigate(communityKey)),
                        const SizedBox(width: 12),
                      ],
                      IconButton(
                        tooltip: dark
                            ? 'Switch to light theme'
                            : 'Switch to dark theme',
                        onPressed: onTheme,
                        icon: Icon(
                          dark
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (wide)
                        GradientButton(
                          label: 'Join the movement',
                          compact: true,
                          onPressed: () => onNavigate(communityKey),
                        )
                      else
                        IconButton(
                          tooltip: 'Join the movement',
                          onPressed: () => onNavigate(communityKey),
                          icon: const Icon(Icons.arrow_forward_rounded),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({Key? key, required this.onTap}) : super(key: key);
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 8),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: <Color>[LearnExpoPalette.mint, LearnExpoPalette.sky],
              ),
            ),
            child: const Icon(
              Icons.auto_awesome,
              size: 17,
              color: LearnExpoPalette.midnight,
            ),
          ),
          const SizedBox(width: 9),
          Text(
            'LearnExpo',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontSize: 18, letterSpacing: -0.7),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink(this.label, this.onTap, {Key? key}) : super(key: key);
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({Key? key, required this.onExplore, required this.onJoin})
      : super(key: key);
  final VoidCallback onExplore;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width >= 840;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 750),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF0B1020),
            Color(0xFF10283A),
            Color(0xFF11231F),
          ],
        ),
      ),
      child: Stack(
        children: <Widget>[
          const Positioned(
            top: 90,
            right: -80,
            child: Halo(color: LearnExpoPalette.sky, size: 300),
          ),
          const Positioned(
            bottom: 30,
            left: -80,
            child: Halo(color: LearnExpoPalette.mint, size: 280),
          ),
          Positioned(
            right: wide ? 40 : -90,
            bottom: 28,
            child: const DottedGlobe(color: LearnExpoPalette.mint, size: 370),
          ),
          PageSection(
            padding: const EdgeInsets.fromLTRB(24, 170, 24, 100),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        flex: 11,
                        child: _HeroCopy(
                          text: text,
                          onExplore: onExplore,
                          onJoin: onJoin,
                        ),
                      ),
                      const SizedBox(width: 45),
                      const Expanded(flex: 9, child: _HeroOrbit()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _HeroCopy(
                        text: text,
                        onExplore: onExplore,
                        onJoin: onJoin,
                      ),
                      const SizedBox(height: 60),
                      const Center(child: _HeroOrbit()),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    Key? key,
    required this.text,
    required this.onExplore,
    required this.onJoin,
  }) : super(key: key);
  final TextTheme text;
  final VoidCallback onExplore;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (BuildContext context, double value, Widget? child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 28 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const _SignalChip(label: 'A HUMAN DEVELOPMENT ECOSYSTEM'),
          const SizedBox(height: 28),
          Text(
            'Grow into\nwho you can\nbecome.',
            style: text.displayLarge!.copyWith(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.width < 430 ? 52 : 72,
            ),
          ),
          const SizedBox(height: 26),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'LearnExpo connects knowledge, health, purpose, and contribution—so individual growth can become a force for a better world.',
              style: text.bodyLarge!.copyWith(
                color: Colors.white.withOpacity(.76),
              ),
            ),
          ),
          const SizedBox(height: 34),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: <Widget>[
              GradientButton(
                label: 'Explore your potential',
                onPressed: onExplore,
              ),
              _OutlineButton(label: 'Why LearnExpo', onPressed: onJoin),
            ],
          ),
          const SizedBox(height: 58),
          Wrap(
            spacing: 28,
            runSpacing: 14,
            children: const <Widget>[
              _HeroProof(number: '15', label: 'dimensions of growth'),
              _HeroProof(number: '1', label: 'connected life journey'),
              _HeroProof(number: '∞', label: 'ways to contribute'),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroOrbit extends StatefulWidget {
  const _HeroOrbit({Key? key}) : super(key: key);
  @override
  State<_HeroOrbit> createState() => _HeroOrbitState();
}

class _HeroOrbitState extends State<_HeroOrbit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.of(context).size.width < 430 ? .74 : 1;
    return SizedBox(
      width: 390 * scale,
      height: 390 * scale,
      child: Transform.scale(
        scale: scale,
        child: SizedBox(
          width: 390,
          height: 390,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              return Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  Container(
                    width: 315,
                    height: 315,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(.15)),
                    ),
                  ),
                  Container(
                    width: 225,
                    height: 225,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: LearnExpoPalette.mint.withOpacity(.25),
                      ),
                    ),
                  ),
                  const _CoreOrb(),
                  _OrbitCard(
                    angle: _controller.value * 6.283 + .2,
                    label: 'Mind',
                    icon: Icons.psychology_alt_outlined,
                    color: LearnExpoPalette.sky,
                    radius: 165,
                  ),
                  _OrbitCard(
                    angle: _controller.value * 6.283 + 2.25,
                    label: 'Purpose',
                    icon: Icons.auto_awesome_outlined,
                    color: LearnExpoPalette.mint,
                    radius: 156,
                  ),
                  _OrbitCard(
                    angle: _controller.value * 6.283 + 4.35,
                    label: 'Impact',
                    icon: Icons.public_outlined,
                    color: LearnExpoPalette.sunrise,
                    radius: 165,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CoreOrb extends StatelessWidget {
  const _CoreOrb({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: <Color>[
            Color(0xFF92F6D0),
            Color(0xFF267A72),
            Color(0xFF13263A),
          ],
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: LearnExpoPalette.mint.withOpacity(.4),
            blurRadius: 45,
            spreadRadius: 8,
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 47),
      ),
    );
  }
}

class _OrbitCard extends StatelessWidget {
  const _OrbitCard({
    Key? key,
    required this.angle,
    required this.label,
    required this.icon,
    required this.color,
    required this.radius,
  }) : super(key: key);
  final double angle;
  final String label;
  final IconData icon;
  final Color color;
  final double radius;
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(MathCos.cos(angle) * radius, MathCos.sin(angle) * radius),
      child: Transform.rotate(
        angle: -angle,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFF17243A).withOpacity(.85),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MathCos {
  static double cos(double value) => _sin(value + 1.5707963267948966);
  static double sin(double value) => _sin(value);
  static double _sin(double x) {
    double y = x % 6.283185307179586;
    if (y > 3.141592653589793) y -= 6.283185307179586;
    final double y2 = y * y;
    return y * (1 - y2 / 6 + y2 * y2 / 120 - y2 * y2 * y2 / 5040);
  }
}

class _SignalChip extends StatelessWidget {
  const _SignalChip({Key? key, required this.label}) : super(key: key);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withOpacity(.18)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: LearnExpoPalette.mint,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
      ),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  const _OutlineButton({Key? key, required this.label, required this.onPressed})
      : super(key: key);
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.play_arrow_rounded, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: BorderSide(color: Colors.white.withOpacity(.25)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
        shape: const StadiumBorder(),
      ),
    );
  }
}

class _HeroProof extends StatelessWidget {
  const _HeroProof({Key? key, required this.number, required this.label})
      : super(key: key);
  final String number;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          number,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: LearnExpoPalette.mint,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Colors.white.withOpacity(.65)),
        ),
      ],
    );
  }
}

class _ProgressSection extends StatelessWidget {
  const _ProgressSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionHeading(
            eyebrow: 'CHAPTER 01 — POSSIBILITY',
            title: 'We have learned\nto do extraordinary things.',
            body:
                'Humanity has extended life, decoded the universe, connected continents, and placed knowledge in billions of hands. The next frontier is learning how to become wiser with what we can do.',
          ),
          const SizedBox(height: 54),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool wide = constraints.maxWidth > 720;
              final List<_ProgressCard> cards = const <_ProgressCard>[
                _ProgressCard(
                  value: '8.1B',
                  label: 'people, each with a unique capacity to grow',
                  icon: Icons.people_outline_rounded,
                  color: LearnExpoPalette.sky,
                ),
                _ProgressCard(
                  value: '1',
                  label: 'planet asking for our shared care',
                  icon: Icons.public_outlined,
                  color: LearnExpoPalette.mint,
                ),
                _ProgressCard(
                  value: '∞',
                  label: 'possibilities when learning meets purpose',
                  icon: Icons.auto_awesome_outlined,
                  color: LearnExpoPalette.sunrise,
                ),
              ];
              return wide
                  ? Row(
                      children: cards
                          .map(
                            (c) => Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 16),
                                child: c,
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : Column(
                      children: cards
                          .map(
                            (c) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: c,
                            ),
                          )
                          .toList(),
                    );
            },
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    Key? key,
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  }) : super(key: key);
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 38),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.displayMedium!.copyWith(fontSize: 42),
          ),
          const SizedBox(height: 9),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(.64),
                ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeSection extends StatelessWidget {
  const _ChallengeSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: dark ? const Color(0xFF101828) : const Color(0xFFF0F3F0),
      child: PageSection(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth > 830;
            final Widget content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SectionHeading(
                  eyebrow: 'CHAPTER 02 — THE GAP',
                  title: 'Progress is real.\nSo are the questions ahead.',
                  body:
                      'Stress, disconnection, preventable illness, widening skill gaps, and ecological pressure ask more from us than information alone. Awareness is not fear—it is the beginning of thoughtful action.',
                ),
                const SizedBox(height: 26),
                Text(
                  'The answer is not to do more. It is to grow more whole.',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: LearnExpoPalette.mint,
                      ),
                ),
              ],
            );
            final Widget chart = const _ChallengeChart();
            return wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(child: content),
                      const SizedBox(width: 60),
                      Expanded(child: chart),
                    ],
                  )
                : Column(
                    children: <Widget>[
                      content,
                      const SizedBox(height: 44),
                      chart,
                    ],
                  );
          },
        ),
      ),
    );
  }
}

class _ChallengeChart extends StatelessWidget {
  const _ChallengeChart({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    const List<_ChartPoint> points = <_ChartPoint>[
      _ChartPoint('Well-being', .78, LearnExpoPalette.mint),
      _ChartPoint('Connection', .63, LearnExpoPalette.sky),
      _ChartPoint('Purpose', .56, LearnExpoPalette.lavender),
      _ChartPoint('Planet', .71, LearnExpoPalette.sunrise),
      _ChartPoint('Opportunity', .67, LearnExpoPalette.coral),
    ];
    return GlassPanel(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.insights_outlined, color: LearnExpoPalette.mint),
              const SizedBox(width: 10),
              Text(
                'Areas asking for attention',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 28),
          ...points.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 17),
              child: _ProgressBar(point: p),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'A balanced life can be designed—one practice, one relationship, and one contribution at a time.',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(.58),
                ),
          ),
        ],
      ),
    );
  }
}

class _ChartPoint {
  const _ChartPoint(this.label, this.value, this.color);
  final String label;
  final double value;
  final Color color;
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({Key? key, required this.point}) : super(key: key);
  final _ChartPoint point;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(point.label, style: Theme.of(context).textTheme.labelLarge),
              Text(
                '${(point.value * 100).round()}%',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.copyWith(color: point.color),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: point.value),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (BuildContext context, double value, Widget? child) =>
                  LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(.08),
                valueColor: AlwaysStoppedAnimation<Color>(point.color),
              ),
            ),
          ),
        ],
      );
}

class _TurningPointSection extends StatelessWidget {
  const _TurningPointSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: GlassPanel(
        color: const Color(0xFF165C50).withOpacity(.14),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 52),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Eyebrow(
              'CHAPTER 03 — A DIFFERENT QUESTION',
              color: LearnExpoPalette.mint,
            ),
            const SizedBox(height: 24),
            Text(
              'What if education was designed to develop the whole human?',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            Text(
              'Not a race for credentials. A lifelong practice of becoming more capable, compassionate, and useful to the world around us.',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(.72),
                  ),
            ),
            const SizedBox(height: 34),
            const Wrap(
              spacing: 12,
              runSpacing: 12,
              children: <Widget>[
                _ValueChip('Learn deeply'),
                _ValueChip('Live consciously'),
                _ValueChip('Build responsibly'),
                _ValueChip('Serve generously'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueChip extends StatelessWidget {
  const _ValueChip(this.label, {Key? key}) : super(key: key);
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: LearnExpoPalette.mint.withOpacity(.32)),
        ),
        child: Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelLarge!.copyWith(color: LearnExpoPalette.mint),
        ),
      );
}

class _PillarsSection extends StatefulWidget {
  const _PillarsSection({Key? key}) : super(key: key);
  @override
  State<_PillarsSection> createState() => _PillarsSectionState();
}

class _PillarsSectionState extends State<_PillarsSection> {
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 920;
    final Pillar pillar = pillars[selected];
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Theme.of(context).scaffoldBackgroundColor,
            Theme.of(context).colorScheme.primary.withOpacity(.045),
          ],
        ),
      ),
      child: PageSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeading(
              eyebrow: 'CHAPTER 04 — THE LEARNEXPO WAY',
              title: 'A life is not one\nlearning track.',
              body:
                  'Every part of you affects every other part. LearnExpo brings the dimensions of a complete life into one connected, human-centred journey.',
            ),
            const SizedBox(height: 48),
            wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        flex: 9,
                        child: _PillarGrid(
                          selected: selected,
                          onSelected: (int index) =>
                              setState(() => selected = index),
                        ),
                      ),
                      const SizedBox(width: 34),
                      Expanded(flex: 6, child: _PillarFocus(pillar: pillar)),
                    ],
                  )
                : Column(
                    children: <Widget>[
                      _PillarFocus(pillar: pillar),
                      const SizedBox(height: 20),
                      _PillarGrid(
                        selected: selected,
                        onSelected: (int index) =>
                            setState(() => selected = index),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class _PillarGrid extends StatelessWidget {
  const _PillarGrid({
    Key? key,
    required this.selected,
    required this.onSelected,
  }) : super(key: key);
  final int selected;
  final ValueChanged<int> onSelected;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List<Widget>.generate(pillars.length, (int index) {
        final Pillar pillar = pillars[index];
        final bool active = selected == index;
        return _PillarTile(
          pillar: pillar,
          active: active,
          onTap: () => onSelected(index),
        );
      }),
    );
  }
}

class _PillarTile extends StatefulWidget {
  const _PillarTile({
    Key? key,
    required this.pillar,
    required this.active,
    required this.onTap,
  }) : super(key: key);
  final Pillar pillar;
  final bool active;
  final VoidCallback onTap;
  @override
  State<_PillarTile> createState() => _PillarTileState();
}

class _PillarTileState extends State<_PillarTile> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final bool active = widget.active || hover;
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: Semantics(
        button: true,
        selected: widget.active,
        label: 'Explore ${widget.pillar.title}',
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(17),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 119,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            transform: Matrix4.translationValues(0, active ? -3 : 0, 0),
            decoration: BoxDecoration(
              color: active
                  ? widget.pillar.color.withOpacity(.16)
                  : Theme.of(context).colorScheme.onSurface.withOpacity(.035),
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: active
                    ? widget.pillar.color.withOpacity(.75)
                    : Theme.of(context).colorScheme.onSurface.withOpacity(.08),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(widget.pillar.icon, size: 19, color: widget.pillar.color),
                const SizedBox(height: 10),
                Text(
                  widget.pillar.shortTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PillarFocus extends StatelessWidget {
  const _PillarFocus({Key? key, required this.pillar}) : super(key: key);
  final Pillar pillar;
  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      child: GlassPanel(
        key: ValueKey<String>(pillar.title),
        padding: const EdgeInsets.all(28),
        color: pillar.color.withOpacity(.11),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: pillar.color.withOpacity(.20),
                shape: BoxShape.circle,
              ),
              child: Icon(pillar.icon, color: pillar.color, size: 26),
            ),
            const SizedBox(height: 30),
            Text(
              pillar.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 13),
            Text(
              pillar.description,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color:
                        Theme.of(context).colorScheme.onSurface.withOpacity(.7),
                  ),
            ),
            const SizedBox(height: 27),
            const Divider(),
            const SizedBox(height: 18),
            Row(
              children: <Widget>[
                Icon(Icons.route_outlined, color: pillar.color, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    pillar.outcome,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _JourneySection extends StatelessWidget {
  const _JourneySection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    const List<_JourneyStep> steps = <_JourneyStep>[
      _JourneyStep(
        '01',
        'Discover',
        'Find the questions, strengths, and causes that light you up.',
      ),
      _JourneyStep(
        '02',
        'Learn',
        'Build foundations through guided paths and human stories.',
      ),
      _JourneyStep(
        '03',
        'Practice',
        'Turn insight into daily habits, projects, and courageous experiments.',
      ),
      _JourneyStep(
        '04',
        'Build',
        'Create work, ventures, relationships, and solutions with care.',
      ),
      _JourneyStep(
        '05',
        'Share',
        'Contribute what you know to a community moving forward together.',
      ),
      _JourneyStep(
        '06',
        'Serve',
        'Use your ability where it can make a real difference.',
      ),
      _JourneyStep(
        '07',
        'Lead',
        'Bring out the best in others through responsible leadership.',
      ),
      _JourneyStep(
        '08',
        'Mentor',
        'Help someone else discover their own path.',
      ),
      _JourneyStep(
        '09',
        'Leave a legacy',
        'Shape a contribution that keeps giving after you are gone.',
      ),
    ];
    return Container(
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF0F1A27)
          : const Color(0xFFF6F5EF),
      child: PageSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeading(
              eyebrow: 'CHAPTER 05 — THE JOURNEY',
              title: 'Your growth becomes\na path for others.',
              body:
                  'There is no finish line for a meaningful life. There are seasons of discovery, practice, contribution, and renewal—each one building on the last.',
            ),
            const SizedBox(height: 50),
            _JourneyRoadmap(steps: steps),
          ],
        ),
      ),
    );
  }
}

class _JourneyStep {
  const _JourneyStep(this.number, this.title, this.body);
  final String number;
  final String title;
  final String body;
}

class _JourneyRoadmap extends StatelessWidget {
  const _JourneyRoadmap({Key? key, required this.steps}) : super(key: key);
  final List<_JourneyStep> steps;
  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 760;
    return wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: steps
                .map(
                  (step) => Expanded(
                    child: _JourneyNode(step: step, horizontal: true),
                  ),
                )
                .toList(),
          )
        : Column(
            children: steps
                .map((step) => _JourneyNode(step: step, horizontal: false))
                .toList(),
          );
  }
}

class _JourneyNode extends StatelessWidget {
  const _JourneyNode({Key? key, required this.step, required this.horizontal})
      : super(key: key);
  final _JourneyStep step;
  final bool horizontal;
  @override
  Widget build(BuildContext context) {
    final Color color = <Color>[
      LearnExpoPalette.mint,
      LearnExpoPalette.sky,
      LearnExpoPalette.sunrise,
      LearnExpoPalette.lavender,
    ][int.parse(step.number) % 4];
    final Widget dot = Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(.16),
        border: Border.all(color: color),
      ),
      child: Center(
        child: Text(
          step.number,
          style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
    );
    final Widget info = Padding(
      padding: horizontal
          ? const EdgeInsets.only(top: 17, right: 10)
          : const EdgeInsets.only(left: 16, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            step.title,
            style: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            step.body,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(.64),
                ),
          ),
        ],
      ),
    );
    if (horizontal)
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              dot,
              Expanded(
                child: Container(height: 1, color: color.withOpacity(.35)),
              ),
            ],
          ),
          info,
        ],
      );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          children: <Widget>[
            dot,
            Container(width: 1, height: 46, color: color.withOpacity(.35)),
          ],
        ),
        Expanded(child: info),
      ],
    );
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 850;
    final Widget copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeading(
          eyebrow: 'CHAPTER 06 — ONE CONNECTED LIFE',
          title: 'Meet the dashboard\nthat sees the whole you.',
          body:
              'An AI mentor, daily missions, growth practices, and real-world projects come together in one calm home for your unfolding journey.',
        ),
        const SizedBox(height: 28),
        const _MiniFeature(
          icon: Icons.auto_awesome_outlined,
          title: 'AI mentor',
          body: 'A reflective guide for your next meaningful step.',
        ),
        const _MiniFeature(
          icon: Icons.today_outlined,
          title: 'Daily missions',
          body: 'Small, adaptable actions that become lasting change.',
        ),
        const _MiniFeature(
          icon: Icons.volunteer_activism_outlined,
          title: 'Impact log',
          body:
              'See how your actions support the people and planet around you.',
        ),
      ],
    );
    return PageSection(
      child: wide
          ? Row(
              children: <Widget>[
                Expanded(child: copy),
                const SizedBox(width: 52),
                const Expanded(child: _DashboardMockup()),
              ],
            )
          : Column(
              children: <Widget>[
                copy,
                const SizedBox(height: 44),
                const _DashboardMockup(),
              ],
            ),
    );
  }
}

class _MiniFeature extends StatelessWidget {
  const _MiniFeature({
    Key? key,
    required this.icon,
    required this.title,
    required this.body,
  }) : super(key: key);
  final IconData icon;
  final String title;
  final String body;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 17),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: LearnExpoPalette.mint.withOpacity(.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: LearnExpoPalette.mint, size: 19),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: Theme.of(
                      context,
                    )
                        .textTheme
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    body,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(.64),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _DashboardMockup extends StatelessWidget {
  const _DashboardMockup({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(14),
      borderRadius: 32,
      child: Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: const Color(0xFF101927),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                const CircleAvatar(
                  backgroundColor: LearnExpoPalette.mint,
                  child: Icon(
                    Icons.person_outline,
                    color: LearnExpoPalette.midnight,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Good morning, Aanya',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.white70,
                ),
              ],
            ),
            const SizedBox(height: 21),
            const Text(
              'Your growth, today',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            const _MissionCard(),
            const SizedBox(height: 14),
            Row(
              children: const <Widget>[
                Expanded(
                  child: _MetricTile(
                    value: '74%',
                    label: 'weekly rhythm',
                    color: LearnExpoPalette.mint,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _MetricTile(
                    value: '12',
                    label: 'service hours',
                    color: LearnExpoPalette.sky,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: const <Widget>[
                Expanded(
                  child: _MetricTile(
                    value: '03',
                    label: 'learning paths',
                    color: LearnExpoPalette.sunrise,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _MetricTile(
                    value: '08',
                    label: 'day streak',
                    color: LearnExpoPalette.lavender,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: <Color>[Color(0xFF1C665A), Color(0xFF216179)],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            Text(
              'TODAY\'S MISSION',
              style: TextStyle(
                color: LearnExpoPalette.mint,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 7),
            Text(
              'Give someone your full attention.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 7),
            Text(
              'A small practice in presence and connection.',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      );
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    Key? key,
    required this.value,
    required this.label,
    required this.color,
  }) : super(key: key);
  final String value;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white60, fontSize: 11),
            ),
          ],
        ),
      );
}

class _PossibilitySection extends StatelessWidget {
  const _PossibilitySection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF111A27)
          : const Color(0xFFF3F6F2),
      child: PageSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeading(
              eyebrow: 'CHAPTER 07–09 — TURN INTENTION INTO ACTION',
              title: 'Build a livelihood.\nBuild a life.',
              body:
                  'Personal prosperity and collective progress can reinforce each other. LearnExpo makes room for ambitious ventures, strong bodies, clear minds, and useful work.',
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints c) {
                final bool wide = c.maxWidth > 760;
                final cards = const <Widget>[
                  _PossibilityCard(
                    icon: Icons.rocket_launch_outlined,
                    color: LearnExpoPalette.sunrise,
                    label: 'ENTREPRENEURSHIP',
                    title: 'Start with a problem worth solving.',
                    items: <String>[
                      'Idea validation',
                      'Business canvas',
                      'Mentor circles',
                      'Investor readiness',
                    ],
                  ),
                  _PossibilityCard(
                    icon: Icons.monitor_heart_outlined,
                    color: LearnExpoPalette.coral,
                    label: 'HEALTH & FITNESS',
                    title: 'Have the energy to live your values.',
                    items: <String>[
                      'Movement plans',
                      'Nutrition basics',
                      'Yoga and meditation',
                      'Sleep and recovery',
                    ],
                  ),
                ];
                return wide
                    ? Row(
                        children: <Widget>[
                          Expanded(child: cards[0]),
                          const SizedBox(width: 18),
                          Expanded(child: cards[1]),
                        ],
                      )
                    : Column(
                        children: <Widget>[
                          cards[0],
                          const SizedBox(height: 18),
                          cards[1],
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PossibilityCard extends StatelessWidget {
  const _PossibilityCard({
    Key? key,
    required this.icon,
    required this.color,
    required this.label,
    required this.title,
    required this.items,
  }) : super(key: key);
  final IconData icon;
  final Color color;
  final String label;
  final String title;
  final List<String> items;
  @override
  Widget build(BuildContext context) => GlassPanel(
        color: color.withOpacity(.08),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(.18),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 28),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: color,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 22),
            ...items.map(
              (String item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.check_circle_outline, size: 17, color: color),
                    const SizedBox(width: 9),
                    Text(item, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}

class _WisdomSection extends StatelessWidget {
  const _WisdomSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 800;
    final Widget copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeading(
          eyebrow: 'CHAPTER 10 — INNER GROWTH',
          title: 'A quieter place\nto become more human.',
          body:
              'Wisdom does not belong to one culture or tradition. LearnExpo creates space to reflect on mindfulness, compassion, ethics, gratitude, purpose, and service—with humility, curiosity, and respect for diverse beliefs.',
        ),
        const SizedBox(height: 27),
        const Wrap(
          spacing: 10,
          runSpacing: 10,
          children: <Widget>[
            _ValueChip('Self-awareness'),
            _ValueChip('Mindfulness'),
            _ValueChip('Compassion'),
            _ValueChip('Purpose'),
            _ValueChip('Gratitude'),
            _ValueChip('Service'),
          ],
        ),
      ],
    );
    final Widget reflection = const _ReflectionCard();
    return PageSection(
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(child: copy),
                const SizedBox(width: 58),
                Expanded(child: reflection),
              ],
            )
          : Column(
              children: <Widget>[copy, const SizedBox(height: 42), reflection],
            ),
    );
  }
}

class _ReflectionCard extends StatelessWidget {
  const _ReflectionCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF1C294B),
            Color(0xFF3C3564),
            Color(0xFF124F4A),
          ],
        ),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Stack(
        children: <Widget>[
          const Positioned(
            top: 62,
            left: 55,
            child: Halo(color: LearnExpoPalette.lavender, size: 120),
          ),
          const Positioned(
            bottom: 60,
            right: 56,
            child: Halo(color: LearnExpoPalette.mint, size: 130),
          ),
          Center(
            child: Container(
              width: 148,
              height: 148,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.08),
                border: Border.all(color: Colors.white.withOpacity(.28)),
              ),
              child: const Icon(
                Icons.self_improvement_outlined,
                color: Colors.white,
                size: 58,
              ),
            ),
          ),
          Positioned(
            left: 28,
            right: 28,
            bottom: 28,
            child: GlassPanel(
              color: const Color(0xFF101725).withOpacity(.55),
              padding: const EdgeInsets.all(16),
              child: const Text(
                '“A meaningful life begins with learning to be present.”',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactSection extends StatelessWidget {
  const _ImpactSection({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF0B1020),
            Color(0xFF123F43),
            Color(0xFF10213C),
          ],
        ),
      ),
      child: PageSection(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints c) {
            final bool wide = c.maxWidth > 830;
            final Widget copy = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _SignalChip(
                  label: 'CHAPTER 11 — BUILDING A BETTER WORLD',
                ),
                const SizedBox(height: 22),
                Text(
                  'What kind of world do we want future generations to inherit?',
                  style: Theme.of(
                    context,
                  ).textTheme.displayMedium!.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(
                  'One person who learns, cares, and acts can create ripples through families, teams, neighbourhoods, and future generations. Your daily choices are not too small to matter.',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white.withOpacity(.72),
                      ),
                ),
                const SizedBox(height: 31),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: <Widget>[
                    _ImpactPill('Open knowledge'),
                    _ImpactPill('Clean energy'),
                    _ImpactPill('Community service'),
                    _ImpactPill('Ethical technology'),
                    _ImpactPill('Social enterprise'),
                  ],
                ),
              ],
            );
            final Widget map = const _ImpactMap();
            return wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(child: copy),
                      const SizedBox(width: 42),
                      Expanded(child: map),
                    ],
                  )
                : Column(
                    children: <Widget>[copy, const SizedBox(height: 44), map],
                  );
          },
        ),
      ),
    );
  }
}

class _ImpactPill extends StatelessWidget {
  const _ImpactPill(this.label, {Key? key}) : super(key: key);
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.07),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withOpacity(.14)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
}

class _ImpactMap extends StatelessWidget {
  const _ImpactMap({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 350,
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            const DottedGlobe(color: LearnExpoPalette.mint, size: 330),
            const _ImpactPoint(left: 70, top: 112, label: 'Learning circle'),
            const _ImpactPoint(left: 185, top: 78, label: 'Tree initiative'),
            const _ImpactPoint(right: 22, bottom: 104, label: 'Mentor hour'),
            const _ImpactPoint(right: 90, top: 215, label: 'New venture'),
            Positioned(
              bottom: 6,
              child: Text(
                'Every good action connects.',
                style: TextStyle(
                  color: Colors.white.withOpacity(.72),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
}

class _ImpactPoint extends StatelessWidget {
  const _ImpactPoint({
    Key? key,
    this.left,
    this.right,
    this.top,
    this.bottom,
    required this.label,
  }) : super(key: key);
  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final String label;
  @override
  Widget build(BuildContext context) => Positioned(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: LearnExpoPalette.sunrise,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: LearnExpoPalette.sunrise,
                    blurRadius: 14,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
}

class _CommunitySection extends StatelessWidget {
  const _CommunitySection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const List<_CommunityMember> members = <_CommunityMember>[
      _CommunityMember(Icons.school_outlined, 'Students'),
      _CommunityMember(Icons.lightbulb_outline, 'Creators'),
      _CommunityMember(Icons.record_voice_over_outlined, 'Teachers'),
      _CommunityMember(Icons.biotech_outlined, 'Researchers'),
      _CommunityMember(Icons.rocket_launch_outlined, 'Entrepreneurs'),
      _CommunityMember(Icons.volunteer_activism_outlined, 'Volunteers'),
      _CommunityMember(Icons.code_rounded, 'Builders'),
      _CommunityMember(Icons.handshake_outlined, 'Partners'),
    ];
    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SectionHeading(
            eyebrow: 'CHAPTER 12 — A SHARED WORK',
            title: 'No one transforms\nthe world alone.',
            body:
                'LearnExpo is a gathering place for people who want to develop themselves and contribute their gifts. Different roles. One shared direction.',
            align: CrossAxisAlignment.center,
          ),
          const SizedBox(height: 45),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: members
                .map((member) => _CommunityChip(member: member))
                .toList(),
          ),
          const SizedBox(height: 46),
          GlassPanel(
            color: LearnExpoPalette.mint.withOpacity(.09),
            padding: const EdgeInsets.all(28),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final bool wide = constraints.maxWidth > 660;
                final Widget copy = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Build this movement with us.',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      'Join the early community—whether you are here to learn, mentor, create, or collaborate.',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withOpacity(.65),
                          ),
                    ),
                  ],
                );
                if (wide)
                  return Row(
                    children: <Widget>[
                      Expanded(child: copy),
                      const SizedBox(width: 25),
                      GradientButton(
                        label: 'Join the waitlist',
                        onPressed: () => _WaitlistDialog.show(context),
                      ),
                    ],
                  );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    copy,
                    const SizedBox(height: 20),
                    GradientButton(
                      label: 'Join the waitlist',
                      onPressed: () => _WaitlistDialog.show(context),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CommunityMember {
  const _CommunityMember(this.icon, this.label);
  final IconData icon;
  final String label;
}

class _CommunityChip extends StatelessWidget {
  const _CommunityChip({Key? key, required this.member}) : super(key: key);
  final _CommunityMember member;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(.04),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(.08),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(member.icon, size: 17, color: LearnExpoPalette.mint),
            const SizedBox(width: 8),
            Text(
              member.label,
              style: Theme.of(
                context,
              ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      );
}

class _FutureSection extends StatelessWidget {
  const _FutureSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF0B1020)
          : const Color(0xFFE8F3EE),
      child: PageSection(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: Column(
              children: <Widget>[
                const Eyebrow('CHAPTER 13 — VISION 2050'),
                const SizedBox(height: 21),
                Text(
                  'The future is not something we wait for.\nIt is something we build together.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 20),
                Text(
                  'Imagine millions of people growing in knowledge, character, health, and purpose—then directing that growth toward the problems that matter most.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(.68),
                      ),
                ),
                const SizedBox(height: 35),
                GradientButton(
                  label: 'Be part of what comes next',
                  onPressed: () => _WaitlistDialog.show(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        color: const Color(0xFF070B15),
        child: PageSection(
          padding: const EdgeInsets.fromLTRB(24, 38, 24, 42),
          child: Column(
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Expanded(child: _BrandMark(onTap: _emptyTap)),
                  Text(
                    'Human development, for a better world.',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Divider(color: Colors.white.withOpacity(.12)),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  const Expanded(
                    child: Text(
                      '© 2026 LearnExpo. Built with purpose.',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ),
                  Text(
                    'Privacy  ·  Terms  ·  Contact',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

void _emptyTap() {}

class _WaitlistDialog extends StatefulWidget {
  const _WaitlistDialog({Key? key}) : super(key: key);

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const _WaitlistDialog(),
    );
  }

  @override
  State<_WaitlistDialog> createState() => _WaitlistDialogState();
}

class _WaitlistDialogState extends State<_WaitlistDialog> {
  final TextEditingController _email = TextEditingController();
  bool _submitted = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    final String email = _email.text.trim();
    if (!email.contains('@') || !email.contains('.')) {
      setState(() => _error = 'Enter a valid email address.');
      return;
    }
    setState(() {
      _error = null;
      _submitted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: _submitted ? _success() : _form(),
          ),
        ),
      ),
    );
  }

  Widget _form() {
    return Column(
      key: const ValueKey<String>('form'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Eyebrow('EARLY COMMUNITY'),
        const SizedBox(height: 16),
        Text(
          'A better world needs more people building it.',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Text(
          'Get an invitation when the first LearnExpo paths and community circles open.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(.67),
              ),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _email,
          autofocus: true,
          keyboardType: TextInputType.emailAddress,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: 'Email address',
            errorText: _error,
            prefixIcon: const Icon(Icons.mail_outline_rounded),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Not now'),
            ),
            const Spacer(),
            GradientButton(
              label: 'Count me in',
              compact: true,
              onPressed: _submit,
            ),
          ],
        ),
      ],
    );
  }

  Widget _success() {
    return Column(
      key: const ValueKey<String>('success'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: LearnExpoPalette.mint,
          ),
          child: const Icon(
            Icons.check_rounded,
            color: LearnExpoPalette.midnight,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Welcome to the movement.',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Text(
          'Your place is saved. We’ll be in touch as LearnExpo opens its first community experiences.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(.67),
              ),
        ),
        const SizedBox(height: 22),
        Align(
          alignment: Alignment.centerRight,
          child: GradientButton(
            label: 'Continue exploring',
            compact: true,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}
