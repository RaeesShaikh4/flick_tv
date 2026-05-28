import 'package:flicktv/utils/confetti_widget.dart';
import 'package:flicktv/utils/images.dart';
import 'package:flutter/material.dart';

class ConfettiDemoPage extends StatefulWidget {
  const ConfettiDemoPage({super.key});

  @override
  State<ConfettiDemoPage> createState() => _ConfettiDemoPageState();
}

class _ConfettiDemoPageState extends State<ConfettiDemoPage>
    with TickerProviderStateMixin {
  final GlobalKey<ConfettiWidgetState> _confettiLeftKey = GlobalKey();
  final GlobalKey<ConfettiWidgetState> _confettiRightKey = GlobalKey();

  late AnimationController _iconController;
  late Animation<double> _iconScale;

  late AnimationController _revealController;
  late List<Animation<double>> _sizeAnims;
  late List<Animation<double>> _fadeAnims;

  static const _starts = [0.0, 0.14, 0.30, 0.46, 0.59, 0.70, 0.82, 0.92];
  static const _dur = 0.20;

  static const _confettiDelay = Duration(milliseconds: 350);
  static const _revealDelay   = Duration(milliseconds: 2500);

  @override
  void initState() {
    super.initState();

    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    _iconScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _iconController, curve: Curves.elasticOut),
    );

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    _sizeAnims = _starts.map((s) => CurvedAnimation(
          parent: _revealController,
          curve: Interval(s, (s + _dur).clamp(0.0, 1.0),
              curve: Curves.easeOutCubic),
        )).toList();
    _fadeAnims = _starts.map((s) => CurvedAnimation(
          parent: _revealController,
          curve: Interval(s, (s + _dur * 0.65).clamp(0.0, 1.0),
              curve: Curves.easeIn),
        )).toList();

    _startSequence();
  }

  void _startSequence() {
    _iconController.forward(from: 0);

    Future.delayed(_confettiDelay, () {
      if (mounted) {
        _confettiLeftKey.currentState?.play();
        _confettiRightKey.currentState?.play();
      }
    });

    Future.delayed(_revealDelay, () {
      if (mounted) _revealController.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _iconController.dispose();
    _revealController.dispose();
    super.dispose();
  }

  Widget _reveal(int i, Widget child) => SizeTransition(
        sizeFactor: _sizeAnims[i],
        axisAlignment: 1,
        child: FadeTransition(opacity: _fadeAnims[i], child: child),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141200),
      body: Stack(
        children: [
          ConfettiWidget(
            key: _confettiLeftKey,
            particleCount: 40,
            side: 1,
            duration: const Duration(seconds: 3),
            autoPlay: false,
          ),
          ConfettiWidget(
            key: _confettiRightKey,
            particleCount: 40,
            side: -1,
            duration: const Duration(seconds: 3),
            autoPlay: false,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _iconScale,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Image.asset(Images.logo, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ),
                  _reveal(
                    0,
                    const Padding(
                      padding: EdgeInsets.only(bottom: 2),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          'blinkit',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                  _reveal(
                    1,
                    const Padding(
                      padding: EdgeInsets.only(bottom: 28),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          'MONEY',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                    ),
                  ),
                  _reveal(2, _card(Icons.phone_android_rounded,
                      'Single tap payments',
                      'Enjoy seamless payments without the wait for OTPs')),
                  _reveal(3, _card(Icons.shield_rounded, 'Zero failures',
                      'Zero payment failures ensure you never miss an order')),
                  _reveal(4, _card(Icons.replay_rounded, 'Real-time refunds',
                      'No need to wait for refunds. Blinkit Money refunds are instant!')),
                  const SizedBox(height: 20),
                  _reveal(
                    5,
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _startSequence,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2DBB54),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          textStyle: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        child: const Text('Add Money'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _reveal(
                    6,
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.card_giftcard_rounded,
                              color: Color(0xFFFFD700), size: 22),
                        ),
                        title: const Text('Claim Gift Card',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14)),
                        subtitle: const Text(
                            'Enter gift card details to claim your gift card',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 12)),
                        trailing: const Icon(Icons.chevron_right_rounded,
                            color: Colors.white54),
                        onTap: () {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _reveal(
                    7,
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Enjoy seamless\none tap payments',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0x55FFFFFF),
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(IconData icon, String title, String subtitle) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(14),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFFFFD700), size: 24),
            ),
            title: Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(subtitle,
                  style: const TextStyle(
                      color: Colors.white54, fontSize: 12)),
            ),
          ),
        ),
      );
}
