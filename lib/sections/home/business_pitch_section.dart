import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class BusinessPitchSection extends StatelessWidget {
	const BusinessPitchSection({super.key});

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
				// Base dark-to-light gradient background
				Container(
					width: double.infinity,
					decoration: const BoxDecoration(
						gradient: LinearGradient(
							begin: Alignment.topCenter,
							end: Alignment.bottomCenter,
							colors: [Color(0xFF0F172A), Color(0xFF1F2937)],
						),
					),
				),
				// Spotlight radial glow
				Positioned.fill(
					child: IgnorePointer(
						child: Container(
							decoration: BoxDecoration(
								gradient: RadialGradient(
									colors: [Colors.white54, Colors.transparent],
									radius: 0.65,
									center: Alignment.topCenter,
								),
							),
						),
					),
				),
				// Content as non-positioned child so it defines the Stack height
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
								'Craft Your Unique Pitch',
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
									'We create a sharp value proposition that sells across platforms.',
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
							Center(child: _CtaButton()),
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
		final items = const [
			(FeatherIcons.mic, 'Competitive scan & positioning'),
			(FeatherIcons.type, 'Core pitch (headline, proof, sub-headline)'),
			(FeatherIcons.mic, 'Elevator pitch for website & ads'),
			(FeatherIcons.volume2, '"Why Us" bullets + objection handling'),
		];

		final cross = isMobile ? 1 : 2;
		final spacing = isMobile ? 12.0 : 16.0;

		return Container(
			width: double.infinity,
			decoration: BoxDecoration(
				color: Colors.white,
				borderRadius: BorderRadius.circular(16),
	border: Border.all(color: BusinessPitchSection._gold.withValues(alpha: 0.5), width: 1),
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
							color: BusinessPitchSection._sublabel,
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
							return _FeatureTile(icon: it.$1, text: it.$2, vertical: isMobile);
						},
					),
				],
			),
		);
	}
}

class _FeatureTile extends StatelessWidget {
	const _FeatureTile({required this.icon, required this.text, required this.vertical});
	final IconData icon;
	final String text;
	final bool vertical; // mobile layout uses vertical stacking

	@override
	Widget build(BuildContext context) {
		final iconWidget = Container(
			width: 40,
			height: 40,
			decoration: BoxDecoration(
				shape: BoxShape.circle,
	color: BusinessPitchSection._gold.withValues(alpha: 0.12),
				border: Border.all(color: BusinessPitchSection._gold, width: 1),
			),
			child: Icon(icon, color: BusinessPitchSection._headline, size: 20),
		);

		final textWidget = Text(
			text,
			style: GoogleFonts.poppins(
				fontSize: 14,
				color: BusinessPitchSection._sublabel,
				height: 1.6,
			),
		);

		if (vertical) {
			return Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					iconWidget,
					const SizedBox(height: 8),
					textWidget,
				],
			);
		}

		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				iconWidget,
				const SizedBox(width: 12),
				Expanded(child: textWidget),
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
					color: _hover ? const Color(0xFFB8932F) : BusinessPitchSection._gold,
					borderRadius: BorderRadius.circular(28),
					boxShadow: const [
						BoxShadow(color: Color(0x22000000), blurRadius: 16, offset: Offset(0, 8)),
					],
				),
				padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
				child: Text(
					'Build My Pitch',
					style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
				),
			),
		);
	}
}