import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../theme.dart';

/// Màn hình tạo lời thì thầm mới và gửi lên server (POST /posts).
class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  /// "Danh tính" ẩn danh của người dùng hiện tại khi đăng bài.
  static const int _currentUserId = 99;

  final _formKey = GlobalKey<FormState>();
  final _moodController = TextEditingController();
  final _bodyController = TextEditingController();
  final ApiService _api = ApiService();

  bool _sending = false;

  @override
  void dispose() {
    _moodController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    // Xử lý lỗi: validate đầu vào.
    if (!_formKey.currentState!.validate()) return;

    setState(() => _sending = true);
    try {
      await _api.createWhisper(
        userId: _currentUserId,
        title: _moodController.text.trim(),
        body: _bodyController.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã gửi lời thì thầm của bạn 🌙')),
      );
      // Báo cho màn Home refresh rồi quay lại.
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã xảy ra lỗi không mong muốn.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gửi lời thì thầm',
            style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.nightGradient),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Tâm trạng của bạn',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _moodController,
              maxLength: 40,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                hintText: 'VD: Nhớ nhà, Mệt mỏi, Biết ơn…',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Hãy nhập một tâm trạng';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'Điều bạn muốn thì thầm',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _bodyController,
              maxLength: 280,
              minLines: 6,
              maxLines: 10,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                hintText: 'Viết ra đây, không ai biết bạn là ai…',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().length < 5) {
                  return 'Lời thì thầm cần ít nhất 5 ký tự';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 56,
              child: FilledButton.icon(
                onPressed: _sending ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                icon: _sending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send_rounded, color: Colors.white),
                label: Text(
                  _sending ? 'Đang gửi…' : 'Gửi vào màn đêm',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                '🌙 Lời thì thầm của bạn là ẩn danh',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
