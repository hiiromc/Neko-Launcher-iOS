<div align="center">

# Neko Launcher

</div>

<img align="left" src="assets/neko-icon.jpg" width="128" alt="Neko Launcher Logo" />

![iOS CI](https://github.com/hiiromc/Neko-Launcher-iOS/actions/workflows/beta-release.yml/badge.svg)
![Commit activity](https://img.shields.io/github/commit-activity/m/hiiromc/Neko-Launcher-iOS)
![Release](https://img.shields.io/badge/version-Beta%200.1-blue)
[![Discord](https://img.shields.io/badge/Discord-Join%20Server-5865F2?logo=discord&logoColor=white)](https://discord.gg/Jw7wCfHMyM)

> *Được xây dựng từ mã nguồn của **Amethyst-iOS-25**, mang đến trải nghiệm quen thuộc với nhận diện Neko!*

**Neko Launcher** là trình khởi chạy giúp bạn chơi **Minecraft: Java Edition** trên thiết bị **iOS / iPadOS**.

> **Lưu ý:** Bản **Beta 0.1** này **chưa có nhiều thay đổi hay tính năng khác biệt** so với các launcher cùng nền tảng khác như **Witch Launcher** hay **Amethyst**.

<br clear="left" />

---

## Giới thiệu
**Neko Launcher** là bản fork độc lập từ [`catsruledogs/Amethyst-iOS-25`](https://github.com/catsruledogs/Amethyst-iOS-25). Dự án hướng tới việc duy trì một nhánh iOS gọn nhẹ, dễ bảo trì và có thể mở rộng dần qua từng bản phát hành thay vì dồn quá nhiều thay đổi thiếu ổn định ngay từ đầu.

## Thay đổi trong Beta 0.1
- Giữ thương hiệu và logo Neko.
- Cải thiện thao tác chuột OTG: ẩn con trỏ khi đang kéo và chỉ gửi chuyển động chuột khi đã bắt chuột.
- Cho phép đặt thời lượng nhấn tối thiểu là **1 ms**.
- Sửa lỗi gửi ký tự bàn phím lặp.
- Cập nhật quy trình đóng gói `.ipa` và cấu hình Java runtime.

## Cách tải về
1. Truy cập [GitHub Actions](https://github.com/hiiromc/Neko-Launcher-iOS/actions/workflows/beta-release.yml) và chọn lần chạy mới nhất của `Build iOS beta IPA`.
2. Đăng nhập tài khoản GitHub và cuộn xuống mục **Artifacts**.
3. Tải về tệp `neko-launcher-beta-0.1`.

## Cài đặt & Ký ứng dụng (Sideload)
- File `.ipa` từ GitHub Actions là bản build chưa ký. Bạn cần ký lại (sign) bằng **AltStore**, **SideStore**, **Feather** hoặc chứng chỉ cá nhân trước khi cài lên iPhone/iPad.

## Trạng thái hiện tại & Định hướng phát triển
Đây là bản beta; khả năng tương thích và độ ổn định trên các dòng máy/phiên bản iOS khác nhau chưa được xác nhận đầy đủ. Lộ trình dự kiến:
- **Ngắn hạn:** Đồng bộ bản vá ổn định, tối ưu điều khiển OTG/bàn phím và chuẩn hóa quy trình build/release.
- **Trung hạn:** Cải thiện quản lý runtime/profile, hỗ trợ tùy biến giao diện riêng của Neko và tài liệu hướng dẫn rõ ràng hơn.
- **Dài hạn:** Giữ khả năng cập nhật theo upstream khi cần, tách biệt các module đặc thù để tránh xung đột khi nâng cấp.

## Đóng góp & Báo lỗi
- Khi báo lỗi (Issues), vui lòng ghi rõ dòng máy, phiên bản iOS, cách ký `.ipa`, phiên bản game/runtime và log nếu có.
- Các Pull Request nên giữ phạm vi rõ ràng, kèm mô tả ngắn gọn và kết quả test thực tế.

## Liên kết & Cộng đồng
- Bio: [beacons.ai/hiiro_mc](https://beacons.ai/hiiro_mc)
- Discord: [discord.gg/Jw7wCfHMyM](https://discord.gg/Jw7wCfHMyM)

## Ghi công & Mã nguồn (Credits)
- Mã nguồn gốc: [`catsruledogs/Amethyst-iOS-25`](https://github.com/catsruledogs/Amethyst-iOS-25)
- Nền tảng: **Amethyst** / **PojavLauncher**

Neko Launcher là dự án độc lập, không liên kết với Mojang hay Microsoft. Dự án được cấp phép theo GPL-3.0; các thành phần đi kèm có thể có giấy phép riêng. Xem `LICENSE` và mã nguồn upstream để biết thêm chi tiết.
