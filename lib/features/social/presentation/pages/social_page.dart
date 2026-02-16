import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/config/app_theme.dart';
import '../widgets/duo_mode_view.dart';
import '../widgets/leaderboard_view.dart';

class SocialPage extends StatelessWidget {
  const SocialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppTheme.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: Text(
            'Sosyal',
            style: GoogleFonts.poppins(
              color: AppTheme.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
          bottom: TabBar(
            labelColor: AppTheme.primaryRed,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.primaryRed,
            tabs: const [
              Tab(text: 'Duo Modu'),
              Tab(text: 'Liderlik'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            DuoModeView(),
            LeaderboardView(),
          ],
        ),
      ),
    );
  }
}
