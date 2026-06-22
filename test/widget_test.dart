// Unit test nhanh, không cần mạng: kiểm tra parse JSON và hàm tiện ích.

import 'package:flutter_test/flutter_test.dart';

import 'package:whisper_wall/models/echo.dart';
import 'package:whisper_wall/models/whisper.dart';
import 'package:whisper_wall/utils.dart';

void main() {
  group('Whisper.fromJson', () {
    test('parse đầy đủ các trường', () {
      final w = Whisper.fromJson({
        'id': 1,
        'userId': 5,
        'title': 'nhớ nhà',
        'body': '  một lời thì thầm  ',
      });
      expect(w.id, 1);
      expect(w.userId, 5);
      expect(w.title, 'nhớ nhà');
      expect(w.body, 'một lời thì thầm'); // đã trim
    });

    test('chịu được trường thiếu/null', () {
      final w = Whisper.fromJson({});
      expect(w.id, 0);
      expect(w.userId, 0);
      expect(w.title, '');
      expect(w.body, '');
    });

    test('toJson chứa đúng các trường gửi lên POST', () {
      const w = Whisper(id: 0, userId: 99, title: 'Biết ơn', body: 'cảm ơn');
      expect(w.toJson(), {'userId': 99, 'title': 'Biết ơn', 'body': 'cảm ơn'});
    });
  });

  group('Echo.fromJson', () {
    test('parse comment thành echo', () {
      final e = Echo.fromJson({
        'id': 10,
        'postId': 1,
        'name': 'an',
        'email': 'an@example.com',
        'body': 'vọng lại',
      });
      expect(e.id, 10);
      expect(e.postId, 1);
      expect(e.name, 'an');
      expect(e.body, 'vọng lại');
    });
  });

  group('utils', () {
    test('capitalize', () {
      expect(capitalize('biết ơn'), 'Biết ơn');
      expect(capitalize('   '), '');
    });

    test('firstLetter', () {
      expect(firstLetter('an'), 'A');
      expect(firstLetter(''), '?');
    });
  });
}
