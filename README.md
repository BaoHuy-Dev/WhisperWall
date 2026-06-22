# 🌙 WhisperWall — Bức tường thì thầm (Flutter)

Ứng dụng **Flutter** cho **PRM393 – Test 2 (JSON + REST API)**.

> **Ý tưởng:** Mạng xã hội ẩn danh tối giản. Người dùng gửi những *lời thì thầm*
> (whisper) vào "màn đêm"; người khác đọc và xem *tiếng vọng* (echo) là các phản hồi.
> App dùng REST API `jsonplaceholder.typicode.com` nhưng "biến hoá" dữ liệu cho hợp chủ đề:
> `posts` → lời thì thầm, `comments` → tiếng vọng.

---

## ✅ Đáp ứng đầy đủ yêu cầu đề bài

| # | Yêu cầu | Triển khai |
|---|---------|------------|
| 1 | **Call API** | `https://jsonplaceholder.typicode.com` qua package **http** — xem [api_service.dart](lib/services/api_service.dart) |
| 2 | **GET + POST** | **GET** `/posts`, **GET** `/posts/{id}/comments`, **POST** `/posts` |
| 3 | **Nhiều màn hình + điều hướng** | 4 màn hình: **Splash → Home → Detail → Create**, điều hướng bằng `Navigator.push` + trả kết quả về để tự refresh |
| 4 | **Xử lý lỗi** | Mất mạng, lỗi server (mã ≠ 200/201), timeout, dữ liệu lỗi định dạng, validate form, trạng thái rỗng, nút **Thử lại**, SnackBar |

---

## 🧭 Luồng màn hình

```
SplashScreen (logo + animation 1.8s)
        │  pushReplacement
        ▼
HomeScreen ──(chạm 1 whisper)──► DetailScreen
 (GET /posts)                     (GET /posts/{id}/comments)
        │
        └──(FAB "Thì thầm mới")──► CreateScreen ──(POST /posts)──► pop(true) ──► Home tự refresh
```

## 🌐 Các lời gọi API (REST)

| Method | Endpoint | Màn hình | Mục đích |
|--------|----------|----------|----------|
| `GET`  | `/posts` | Home | Lấy danh sách lời thì thầm |
| `GET`  | `/posts/{id}/comments` | Detail | Lấy tiếng vọng của 1 whisper |
| `POST` | `/posts` | Create | Đăng một lời thì thầm mới |

## 🛡️ Xử lý lỗi (chi tiết)

Toàn bộ tập trung trong [api_service.dart](lib/services/api_service.dart) → ném `ApiException`
với thông điệp tiếng Việt thân thiện; các màn hình hiển thị theo 4 trạng thái
`loading / error / empty / data`:

- **Mất mạng:** bắt `http.ClientException` → "Không có kết nối mạng…".
- **Lỗi server:** kiểm tra `statusCode` → "Máy chủ phản hồi lỗi (mã …)".
- **Timeout:** `.timeout(20s)` → bắt `TimeoutException`.
- **Dữ liệu sai định dạng:** bắt `FormatException`.
- **Validate đầu vào:** form màn Create bắt buộc nhập tâm trạng và nội dung ≥ 5 ký tự.
- **Refresh thất bại khi đã có dữ liệu:** giữ danh sách cũ + báo **SnackBar** có nút *Thử lại*.

---

## 🚀 Cách chạy

```bash
flutter pub get
flutter run            # chọn emulator/máy Android (hoặc -d chrome để demo nhanh trên web)
```

Hoặc mở thư mục bằng **Android Studio / VS Code** → chọn thiết bị → **Run ▶**.

> App cần Internet để gọi API. Quyền `INTERNET` đã khai báo trong
> [AndroidManifest.xml](android/app/src/main/AndroidManifest.xml).

### Kiểm thử & phân tích
```bash
flutter analyze   # No issues found
flutter test      # 6 unit test (parse JSON + tiện ích) — All tests passed
```

---

## 📁 Cấu trúc thư mục

```
lib/
├── main.dart                 # điểm vào, theme, màn hình đầu
├── theme.dart                # bảng màu + ThemeData (Material 3)
├── utils.dart                # capitalize / firstLetter
├── models/
│   ├── whisper.dart          # model + fromJson/toJson
│   └── echo.dart
├── services/
│   └── api_service.dart      # GET + POST + ApiException (xử lý lỗi)
├── screens/
│   ├── splash_screen.dart    # màn mở đầu
│   ├── home_screen.dart      # GET danh sách + điều hướng + pull-to-refresh
│   ├── detail_screen.dart    # GET tiếng vọng
│   └── create_screen.dart    # POST whisper mới (Form + validate)
└── widgets/
    ├── seed_avatar.dart      # avatar tròn nhiều màu
    ├── whisper_card.dart
    ├── echo_tile.dart
    └── state_views.dart      # LoadingView / EmptyView / ErrorView dùng lại
```

## 🎤 Gợi ý trình bày khi bảo vệ

1. **API & GET:** mở `api_service.dart` → giải thích 3 endpoint; demo Home load danh sách.
2. **POST:** mở Create, gửi 1 whisper → server trả `201` → quay lại Home tự refresh.
3. **Điều hướng:** Splash → Home → Detail → Create (`Navigator.push`, trả `bool` để refresh).
4. **Xử lý lỗi:** bật chế độ máy bay rồi mở app → màn "Không có kết nối mạng" + nút *Thử lại*; thử gửi whisper rỗng → thấy báo lỗi validate ngay trên form.
