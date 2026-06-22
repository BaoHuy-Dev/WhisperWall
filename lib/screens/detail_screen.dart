import 'package:flutter/material.dart';

import '../models/echo.dart';
import '../models/whisper.dart';
import '../services/api_service.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets/echo_tile.dart';
import '../widgets/seed_avatar.dart';
import '../widgets/state_views.dart';

enum _Status { loading, error, empty, data }

/// Màn hình chi tiết: 1 lời thì thầm + danh sách tiếng vọng
/// (GET /posts/{id}/comments).
class DetailScreen extends StatefulWidget {
  final Whisper whisper;
  const DetailScreen({super.key, required this.whisper});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final ApiService _api = ApiService();

  _Status _status = _Status.loading;
  String _error = '';
  List<Echo> _echoes = [];

  @override
  void initState() {
    super.initState();
    _loadEchoes();
  }

  Future<void> _loadEchoes() async {
    setState(() => _status = _Status.loading);
    try {
      final list = await _api.fetchEchoes(widget.whisper.id);
      if (!mounted) return;
      setState(() {
        _echoes = list;
        _status = list.isEmpty ? _Status.empty : _Status.data;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _status = _Status.error;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Đã xảy ra lỗi không mong muốn.';
        _status = _Status.error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final whisper = widget.whisper;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lời thì thầm',
            style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.nightGradient),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _buildWhisperCard(whisper),
          _buildEchoesHeader(),
          _buildEchoesSection(),
        ],
      ),
    );
  }

  Widget _buildWhisperCard(Whisper whisper) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SeedAvatar(label: '${whisper.userId}', seed: whisper.userId, size: 48),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Người lạ #${whisper.userId}',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          capitalize(whisper.title),
                          style: const TextStyle(
                              color: AppColors.primary, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              whisper.body,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEchoesHeader() {
    final count = _status == _Status.data ? ' (${_echoes.length})' : '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Row(
        children: [
          const Icon(Icons.forum_rounded, size: 22, color: AppColors.accent),
          const SizedBox(width: 8),
          Text(
            'Tiếng vọng$count',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEchoesSection() {
    switch (_status) {
      case _Status.loading:
        return const SizedBox(
          height: 160,
          child: LoadingView(message: 'Đang gọi những tiếng vọng…'),
        );
      case _Status.error:
        return SizedBox(
          height: 200,
          child: ErrorView(message: _error, onRetry: _loadEchoes),
        );
      case _Status.empty:
        return const SizedBox(
          height: 160,
          child: EmptyView(
            icon: Icons.forum_outlined,
            message: 'Chưa có tiếng vọng nào cho lời thì thầm này.',
          ),
        );
      case _Status.data:
        return Column(
          children: [
            const SizedBox(height: 4),
            ..._echoes.map((echo) => EchoTile(echo: echo)),
          ],
        );
    }
  }
}
