import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/config/app_theme.dart';

class LeaderboardView extends StatelessWidget {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final mockUsers = [
      {'name': 'Mert Demir', 'score': 2450, 'rank': 1, 'avatar': Colors.blue},
      {'name': 'Zeynep Yılmaz', 'score': 2100, 'rank': 2, 'avatar': Colors.purple},
      {'name': 'Ayşe Kaya', 'score': 1850, 'rank': 3, 'avatar': Colors.orange},
      {'name': 'Sen', 'score': 1250, 'rank': 4, 'avatar': AppTheme.primaryRed, 'isMe': true},
      {'name': 'Mehmet Çelik', 'score': 900, 'rank': 5, 'avatar': Colors.green},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: mockUsers.length,
      itemBuilder: (context, index) {
        final user = mockUsers[index];
        final isMe = user['isMe'] == true;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: isMe ? AppTheme.primaryRed.withOpacity(0.1) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: isMe ? Border.all(color: AppTheme.primaryRed) : null,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Stack(
              alignment: Alignment.center,
              children: [
                if (user['rank'] as int <= 3)
                  const Icon(Icons.workspace_premium, color: Colors.amber, size: 40)
                else
                  SizedBox(
                    width: 40,
                    child: Text(
                      '#${user['rank']}',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
              ],
            ),
            title: Text(
              user['name'] as String,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: isMe ? AppTheme.primaryRed : AppTheme.textDark,
              ),
            ),
            subtitle: Text(
              '${user['score']} PomoCoin',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
            ),
            trailing: CircleAvatar(
              backgroundColor: user['avatar'] as Color,
              child: Text(
                (user['name'] as String)[0],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }
}
