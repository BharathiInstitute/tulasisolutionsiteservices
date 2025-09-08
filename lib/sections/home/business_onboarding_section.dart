import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class BusinessOnboardingSection extends StatelessWidget {
	const BusinessOnboardingSection({super.key});

	static const _gold = Color(0xFFD4AF37);
	static const _headline = Color(0xFF443F3F);
	static const _body = Color(0xFFF78CA2);
	static const _sublabel = Color(0xFF7D5B4C);

	@override
	Widget build(BuildContext context) {
		final width = MediaQuery.of(context).size.width;
		final isMobile = width < 800;

		return Stack(
			children: [
				// Background: subtle sky gradient with a launch glow and smoke
				Positioned.fill(
					child: CustomPaint(
						painter: _RocketLaunchPainter(),
					),
				),
				Container(
					width: double.infinity,
					padding: EdgeInsets.symmetric(
						horizontal: isMobile ? 16 : 32,
						vertical: isMobile ? 28 : 48,
					),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.center,
						children: [
							// Headline
							Text(
								'Smooth Setup, Zero Confusion',
								textAlign: TextAlign.center,
								style: GoogleFonts.josefinSans(
									fontSize: isMobile ? 28 : 40,
									fontWeight: FontWeight.w700,
									color: _headline,
								),
							),
							const SizedBox(height: 10),
							ConstrainedBox(
								constraints: const BoxConstraints(maxWidth: 920),
								child: Text(
									'From kickoff to launch, we ensure everything is organized.',
									textAlign: TextAlign.center,
									style: GoogleFonts.poppins(
										fontSize: isMobile ? 14 : 16,
										color: _body,
										height: 1.6,
										fontWeight: FontWeight.w500,
									),
								),
							),
							const SizedBox(height: 28),

							// Included features card
							Center(
								child: ConstrainedBox(
									constraints: const BoxConstraints(maxWidth: 1000),
									child: _IncludedCard(isMobile: isMobile),
								),
							),

							const SizedBox(height: 28),

							// CTA
							_CtaButton(),
						],
					),
				),
			],
		);
	}
}

class _IncludedCard extends StatelessWidget {
	const _IncludedCard({required this.isMobile});
	final bool isMobile;

	@override
	Widget build(BuildContext context) {
		final items = [
			const _Feature(iconEmoji: '🚀', text: 'Kickoff call + asset collection'),
			const _Feature(iconData: FeatherIcons.checkSquare, text: 'Access/credentials checklist'),
			const _Feature(iconEmoji: '🚀', text: 'Project plan & timeline'),
			const _Feature(iconData: FeatherIcons.checkSquare, text: 'Risk register & mitigation plan'),
		];

		final cross = isMobile ? 1 : 2;
		final spacing = isMobile ? 12.0 : 16.0;

		return Container(
			width: double.infinity,
			decoration: BoxDecoration(
				color: Colors.white,
				borderRadius: BorderRadius.circular(16),
	border: Border.all(color: BusinessOnboardingSection._gold.withValues(alpha: 0.5), width: 1),
				boxShadow: const [
					BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, 10)),
				],
			),
			padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 22, vertical: isMobile ? 16 : 22),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text(
						'What\'s Included',
						style: GoogleFonts.josefinSans(
							fontSize: isMobile ? 18 : 22,
							fontWeight: FontWeight.w700,
							color: BusinessOnboardingSection._sublabel,
						),
					),
					const SizedBox(height: 12),
					GridView.builder(
						shrinkWrap: true,
						physics: const NeverScrollableScrollPhysics(),
						itemCount: items.length,
						gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
							crossAxisCount: cross,
							mainAxisSpacing: spacing,
							crossAxisSpacing: spacing,
							childAspectRatio: isMobile ? 4 : 4.5,
						),
						itemBuilder: (context, i) {
							final it = items[i];
							return _FeatureRow(feature: it, vertical: isMobile);
						},
					),
				],
			),
		);
	}
}

class _Feature {
	final IconData? iconData;
	final String? iconEmoji;
	final String text;
	const _Feature({this.iconData, this.iconEmoji, required this.text});
}

class _FeatureRow extends StatelessWidget {
	const _FeatureRow({required this.feature, required this.vertical});
	final _Feature feature;
	final bool vertical;

	@override
	Widget build(BuildContext context) {
		final circle = Container(
			width: 40,
			height: 40,
			decoration: BoxDecoration(
				shape: BoxShape.circle,
	color: BusinessOnboardingSection._gold.withValues(alpha: 0.12),
				border: Border.all(color: BusinessOnboardingSection._gold, width: 1),
			),
			child: Center(
				child: feature.iconEmoji != null
						? Text(feature.iconEmoji!, style: const TextStyle(fontSize: 20))
						: Icon(feature.iconData, color: BusinessOnboardingSection._headline, size: 20),
			),
		);

		final text = Text(
			feature.text,
			style: GoogleFonts.poppins(
				fontSize: 14,
				color: BusinessOnboardingSection._sublabel,
				height: 1.6,
			),
		);

		if (vertical) {
			return Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					circle,
					const SizedBox(height: 8),
					text,
				],
			);
		}

		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				circle,
				const SizedBox(width: 12),
				Expanded(child: text),
			],
		);
	}
}

class _CtaButton extends StatefulWidget {
	@override
	State<_CtaButton> createState() => _CtaButtonState();
}

class _CtaButtonState extends State<_CtaButton> {
	bool _hover = false;
	@override
	Widget build(BuildContext context) {
		return MouseRegion(
			onEnter: (_) => setState(() => _hover = true),
			onExit: (_) => setState(() => _hover = false),
			child: AnimatedContainer(
				duration: const Duration(milliseconds: 160),
				curve: Curves.easeOut,
				decoration: BoxDecoration(
					color: _hover ? const Color(0xFFB8932F) : BusinessOnboardingSection._gold,
					borderRadius: BorderRadius.circular(28),
					boxShadow: const [
						BoxShadow(color: Color(0x22000000), blurRadius: 16, offset: Offset(0, 8)),
					],
				),
				padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
				child: Text(
					'Start My Onboarding',
					style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
				),
			),
		);
	}
}

class _RocketLaunchPainter extends CustomPainter {
	@override
	void paint(Canvas canvas, Size size) {
		// Sky gradient base
		final rect = Offset.zero & size;
		final sky = Paint()
			..shader = const LinearGradient(
				begin: Alignment.topCenter,
				end: Alignment.bottomCenter,
				colors: [Color(0xFFF8FAFC), Color(0xFFEFF6FF)],
			).createShader(rect);
		canvas.drawRect(rect, sky);

		// Spotlight glow
		final glowShader = RadialGradient(
	colors: [const Color(0xFFFFFFFF).withValues(alpha: 0.35), Colors.transparent],
			radius: 0.55,
			center: const Alignment(0, -0.6),
		).createShader(rect);
		final glowPaint = Paint()..shader = glowShader;
		canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.12), size.width * 0.45, glowPaint);

		// Simple rocket plume
		final plume = Path()
			..moveTo(size.width * 0.5, size.height * 0.20)
			..quadraticBezierTo(size.width * 0.55, size.height * 0.45, size.width * 0.5, size.height * 0.70)
			..quadraticBezierTo(size.width * 0.45, size.height * 0.45, size.width * 0.5, size.height * 0.20)
			..close();
		final plumePaint = Paint()
			..shader = const LinearGradient(
				colors: [Color(0xFFFFE29D), Color(0xFFFFA99D)],
				begin: Alignment.topCenter,
				end: Alignment.bottomCenter,
			).createShader(rect)
			..blendMode = BlendMode.screen
			..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
		canvas.drawPath(plume, plumePaint);

		// Smoke circles
	final smokePaint = Paint()..color = const Color(0xFFE2E8F0).withValues(alpha: 0.6);
		for (int i = 0; i < 6; i++) {
			final dx = size.width * (0.25 + i * 0.1);
			final dy = size.height * (0.75 + (i % 2) * 0.05);
			canvas.drawCircle(Offset(dx, dy), 22 + i * 3.0, smokePaint);
		}
	}

	@override
	bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}