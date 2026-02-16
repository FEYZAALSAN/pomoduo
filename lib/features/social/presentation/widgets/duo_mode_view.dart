import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/config/app_theme.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pomoduo/features/pomodoro/presentation/providers/timer_provider.dart';
import 'package:pomoduo/features/pomodoro/presentation/providers/timer_state.dart';

class DuoModeView extends ConsumerStatefulWidget {
  const DuoModeView({super.key});

  @override
  ConsumerState<DuoModeView> createState() => _DuoModeViewState();
}

class _DuoModeViewState extends ConsumerState<DuoModeView> {
  final TextEditingController _codeController = TextEditingController();
  bool _isRoomCreated = false;
  String? _roomCode;
  bool _isJoined = false;
  bool _isLoading = false;

  void _createRoom() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    if (mounted) {
      setState(() {
        _roomCode = const Uuid().v4().substring(0, 6).toUpperCase();
        _isRoomCreated = true;
        _isJoined = true;
        _isLoading = false;
      });
    }
  }

  void _joinRoom() async {
    if (_codeController.text.length == 6) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 1)); // Simulate network
      if (mounted) {
        setState(() {
          _isJoined = true;
          _isRoomCreated = false;
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Odaya başarıyla katıldın!')),
        );
      }
    }
  }

  void _leaveRoom() {
    setState(() {
      _isRoomCreated = false;
      _isJoined = false;
      _codeController.clear();
      _roomCode = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isJoined) {
      return _buildActiveRoom();
    }
    return _buildJoinCreate();
  }

  Widget _buildJoinCreate() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(Icons.people_outline, size: 48, color: AppTheme.primaryRed),
                const SizedBox(height: 16),
                Text(
                  'Duo Modu',
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Arkadaşınla birlikte odaklan',
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _codeController,
                  textAlign: TextAlign.center,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    hintText: 'ODA KODU',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _joinRoom,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryRed,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isLoading 
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text('Odaya Katıl', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('VEYA', style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: _createRoom,
                    icon: const Icon(Icons.add),
                    label: const Text('Yeni Oda Oluştur'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.textDark,
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveRoom() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryRed.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'BAĞLANDI',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                if (_roomCode != null) ...[
                  Text(
                    'Oda Kodu',
                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      Share.share('Benimle Pomoduo\'da odaklan! Oda Kodum: $_roomCode');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _roomCode!,
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 4,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.copy, size: 20, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
                Consumer(
                  builder: (context, ref, _) {
                    final timerState = ref.watch(timerNotifierProvider).state;
                    String statusText = 'Partnerin bekleniyor...';
                    Color statusColor = Colors.grey;

                    if (timerState == TimerState.running) {
                      statusText = 'Birlikte Odaklanıyorsunuz!';
                      statusColor = Colors.green;
                    } else if (timerState == TimerState.paused) {
                      statusText = 'Partnerin duraklattı';
                      statusColor = Colors.orange;
                    }

                    return Text(
                      statusText,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: statusColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: _leaveRoom,
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                    child: const Text('Odadan Ayrıl'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
