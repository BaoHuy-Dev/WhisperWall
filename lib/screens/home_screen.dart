import 'package:flutter/material.dart';

import '../models/whisper.dart';
import '../services/api_service.dart';
import '../theme.dart';
import '../widgets/state_views.dart';
import '../widgets/whisper_card.dart';
import 'create_screen.dart';
import 'detail_screen.dart';

enum _Status { loading, error, empty, data }

/// Màn hình chính: danh sách lời thì thầm (GET /posts).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _api = ApiService();

  _Status _status = _Status.loading;
  String _error = '';
  List<Whisper> _whispers = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_whispers.isEmpty) {
      setState(() => _status = _Status.loading);
    }
    try {
      final list = await _api.fetchWhispers();
      if (!mounted) return;
      setState(() {
        _whispers = list;
        _status = list.isEmpty ? _Status.empty : _Status.data;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      if (_whispers.isEmpty) {
        // Chưa có dữ liệu -> hiện màn lỗi toàn trang.
        setState(() {
          _error = e.message;
          _status = _Status.error;
        });
      } else {
        // Đã có dữ liệu cũ -> chỉ báo nhẹ bằng SnackBar, giữ danh sách.
        setState(() => _status = _Status.data);
        _showRetrySnackBar(e.message);
      }
    } catch (e) {
      if (!mounted) return;
      if (_whispers.isEmpty) {
        setState(() {
          _error = 'Đã xảy ra lỗi không mong muốn.';
          _status = _Status.error;
        });
      } else {
        _showRetrySnackBar('Đã xảy ra lỗi không mong muốn.');
      }
    }
  }

  void _showRetrySnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(label: 'Thử lại', onPressed: _load),
      ),
    );
  }

  Future<void> _openCreate() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CreateScreen()),
    );
    if (created == true) {
      _load();
    }
  }

  void _openDetail(Whisper whisper) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailScreen(whisper: whisper)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WhisperWall',
            style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.nightGradient),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(28),
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Những lời thì thầm gửi vào màn đêm',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
          ),
        ),
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreate,
        backgroundColor: AppColors.accent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Thì thầm mới',
            style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildBody() {
    switch (_status) {
      case _Status.loading:
        return const LoadingView();
      case _Status.error:
        return ErrorView(message: _error, onRetry: _load);
      case _Status.empty:
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: const EmptyView(
                  message:
                      'Màn đêm đang tĩnh lặng.\nHãy là người đầu tiên thì thầm.',
                ),
              ),
            ],
          ),
        );
      case _Status.data:
        return RefreshIndicator(
          onRefresh: _load,
          color: AppColors.primary,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(top: 8, bottom: 96),
            itemCount: _whispers.length,
            itemBuilder: (context, index) {
              final whisper = _whispers[index];
              return WhisperCard(
                whisper: whisper,
                onTap: () => _openDetail(whisper),
              );
            },
          ),
        );
    }
  }
}
