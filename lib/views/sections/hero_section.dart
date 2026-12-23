import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_theme.dart';
import '../../models/profile.dart';
import '../../viewmodels/portfolio_view_model.dart';
import '../widgets/accent_button.dart';
import '../widgets/floating_circle.dart';
import '../widgets/highlighted_headline.dart';
import '../widgets/reveal.dart';
import '../widgets/section_container.dart';
import '../widgets/typing_terminal.dart';
import '../widgets/float_in.dart';

class HeroSection extends StatefulWidget {
  final Profile profile;
  final ValueChanged<SectionId> onNavigate;
  const HeroSection({super.key, required this.profile, required this.onNavigate});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  Offset _mousePos = Offset.zero;

  static const _links = [
    ('Work', SectionId.work),
    ('About', SectionId.about),
    ('Process', SectionId.process),
    ('Contact', SectionId.contact),
  ];

  static const _proof =
      'Building Flutter payment apps since 2022 in South Africa, Zimbabwe and Eswatini.\n'
      'NFC cards, Mobile Money and POS terminals.';

  static const _softText = Color(0xFFB5ABA4);

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 720;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Reveal(
          delay: const Duration(milliseconds: 150),
          dy: 0.5,
          child: Text.rich(
            TextSpan(
              style: const TextStyle(color: _softText, fontSize: 17, height: 1.5),
              children: [
                TextSpan(
                  text: widget.profile.name,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                ),
                TextSpan(text: '  ·  ${widget.profile.role}  ·  ${widget.profile.location}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: HighlightedHeadline(
            widget.profile.headline,
            style: displayStyle(narrow ? 40 : 76, color: Colors.white24)
                .copyWith(height: 1.04, letterSpacing: narrow ? -1 : -2.5),
            delay: const Duration(milliseconds: 300),
          ),
        ),
        const SizedBox(height: 28),
        Reveal(
          delay: const Duration(milliseconds: 500),
          dy: 0.3,
          child: const Text(_proof,
              style: TextStyle(color: _softText, fontSize: 17, height: 1.5)),
        ),
        const SizedBox(height: 36),
        Reveal(
          delay: const Duration(milliseconds: 650),
          dy: 0.3,
          child: Wrap(spacing: 16, runSpacing: 12, children: [
            AccentButton('See my work', () => widget.onNavigate(SectionId.work)),
            _SecondaryButton(
              label: 'Let’s talk',
              onPressed: () => widget.onNavigate(SectionId.contact),
            ),
          ]),
        ),
      ],
    );

    return MouseRegion(
      onHover: (event) {
        if (!narrow) {
          setState(() {
            _mousePos = event.localPosition;
          });
        }
      },
      child: SectionContainer(
        color: AppColors.ink,
        vertical: 0,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Reveal(
            delay: const Duration(milliseconds: 100),
            dy: -0.1,
            child: _Nav(narrow: narrow, links: _links, onNavigate: widget.onNavigate),
          ),
          Padding(
            padding: EdgeInsets.only(top: narrow ? 48 : 96, bottom: narrow ? 64 : 110),
            child: narrow
                ? Stack(children: [
                    const Positioned(right: -80, top: 0, child: FloatingCircle(size: 220)),
                    text,
                  ])
                : Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Expanded(flex: 11, child: text),
                    const SizedBox(width: 40),
                    Expanded(
                      flex: 9,
                      child: SizedBox(
                        height: 440,
                        child: Stack(children: [
                          // Parallax Circle
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOut,
                            right: 0 - (_mousePos.dx / 50),
                            top: 20 - (_mousePos.dy / 50),
                            child: const FloatingCircle(size: 400),
                          ),
                          Positioned(
                            left: 0,
                            right: 60,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: Reveal(
                                delay: const Duration(milliseconds: 800),
                                dy: 0.12,
                                duration: const Duration(milliseconds: 1000),
                                child: Transform.translate(
                                  offset: Offset(_mousePos.dx / 80, _mousePos.dy / 80),
                                  child: const TypingTerminal(delay: Duration(milliseconds: 1600)),
                                ),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ]),
          ),
        ]),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  const _SecondaryButton({required this.label, required this.onPressed});

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: OutlinedButton(
          onPressed: widget.onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: BorderSide(
              color: _isHovered ? Colors.white : const Color(0xFFB5ABA4),
              width: 1.5,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            backgroundColor: _isHovered ? Colors.white.withOpacity(0.05) : Colors.transparent,
          ),
          child: Text(widget.label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}

class _Nav extends StatelessWidget {
  final bool narrow;
  final List<(String, SectionId)> links;
  final ValueChanged<SectionId> onNavigate;
  const _Nav({required this.narrow, required this.links, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          FloatIn(
            delay: const Duration(milliseconds: 600),
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                style: GoogleFonts.archivo(
                    fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
                children: const [
                  TextSpan(text: 'Fred Oppong'),
                  TextSpan(text: '.dev', style: TextStyle(color: AppColors.accent)),
                ],
              ),
            ),
          ),
          if (!narrow)
            Row(children: [
              for (final (label, id) in links)
                _NavLink(label: label, onTap: () => onNavigate(id)),
            ]),
          AccentButton('Let’s talk', () => onNavigate(SectionId.contact)),
        ]),
        const SizedBox(height: 18),
        Container(width: double.infinity, height: 1, color: Colors.white24),
      ]),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavLink({required this.label, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: TextButton(
        onPressed: widget.onTap,
        style: TextButton.styleFrom(
          foregroundColor: _isHovered ? AppColors.accent : Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.label, style: const TextStyle(fontSize: 15)),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 1,
              width: _isHovered ? 20 : 0,
              color: AppColors.accent,
            ),
          ],
        ),
      ),
    );
  }
}
