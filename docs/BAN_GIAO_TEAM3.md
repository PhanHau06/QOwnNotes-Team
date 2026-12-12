# Bàn giao kỹ thuật QOwnNotes Team — team3

Ngày chốt: 13/12/2026. Giai đoạn tiếp theo: hoàn thiện slide và báo cáo, không mở thêm tính năng.

Git đã đồng bộ `main`, `dev` và `codex/final-acceptance` tại mốc `19ed7d6` (bao gồm merge lịch sử main/dev). Các cập nhật tài liệu bàn giao sau mốc này không thay đổi nguồn ứng dụng hay gói đã kiểm thử.

Tag phát hành: `v24.12.7-team3`, trỏ tới commit `d80c165`. [Release và gói cài](https://github.com/PhanHau06/QOwnNotes-Team/releases/tag/v24.12.7-team3) đã đăng thành công; digest SHA256 của asset GitHub khớp gói nghiệm thu. Phần kỹ thuật đã chốt theo phạm vi trong tài liệu này.

## Sản phẩm

- Ứng dụng tùy biến từ QOwnNotes 24.12.7: bộ đếm ký tự/từ/dòng, thời gian đọc, ba mẫu Meeting/To-do/Journal, nhận diện nhóm và mặc định tiếng Anh.
- Gói: `qownnotes-team_24.12.7+team3_amd64.deb`, 4.434.860 byte.
- SHA256: `120f35f8bd7300052a207310da99052bc66fc98559ae057d09bd6218fe5d16f8`.
- File gói tại `packages/qownnotes-acceptance-26DvZqTf/package-84yhW4zT/` trong bản làm việc Windows. Binary và `.deb` không đưa vào Git.
- Bản cài trên VM: `/usr/bin/QOwnNotes`. Tên ứng dụng: QOwnNotes_Team. About vẫn hiển thị phiên bản nền 24.12.7; `dpkg-query` hiển thị phiên bản gói team3.

## Kết quả đã kiểm tra

| Hạng mục | Kết quả và phạm vi |
| --- | --- |
| Build | Ubuntu 20.04.4 x86_64, Qt 5.12.8, GCC 9.4; RESULT=0 và REBUILD_RESULT=0 |
| Nguồn | 735 đầu vào tĩnh, 18 project qmake, 10 resources; không có gitlink |
| Bộ đếm | Rỗng, xuống dòng, Unicode, tab/khoảng trắng, 200/201 từ, 20.000 từ; tốc độ 200/50, bật/tắt và giữ Settings theo biên bản |
| Mẫu | Ba mẫu và ngày, Cancel; trùng tên To-do/Journal; root và thư mục con tách biệt. Lỗi nối timestamp khi root có tên trùng đã sửa và thử lại trên gói cài |
| Nội dung mẫu đã sửa | Chèn dấu ngày vào bản đầu, tạo To-do (2), mở lại bản đầu còn nguyên. Thoát hẳn và mở từ launcher vẫn giữ dấu ngày |
| Ghi chú dài | 20.000 từ cập nhật khi chèn ngày và Undo, số đếm từ 99999 về 99999 sau Undo; kiểm tra phản hồi chức năng, không phải benchmark độ trễ |
| Đóng gói | team3, amd64, metadata, dependency, desktop entry, icon và giấy phép; PACKAGE_RESULT=0 |
| VM | Nâng cấp team2 lên team3, gỡ/cài lại, hash binary khớp, 40 file/liên kết giữ nguyên; launcher icon nhóm mở được ứng dụng tiếng Anh |
| Ubuntu sạch | Container ubuntu:20.04 mới, không có GCC/G++/qmake; APT tự kéo runtime, ldd không thiếu thư viện, --version chạy được, startup offscreen và mặc định en, gỡ/cài lại; CLEAN_UBUNTU_RESULT=0 |

Kiểm tra container bổ sung cho GUI tương tác trên VM. Không mô tả đây là thử desktop GUI trên một VM Ubuntu sạch riêng. Không suy ra hỗ trợ mọi bản Ubuntu hoặc mọi desktop. Tray phụ thuộc desktop và chưa có kết quả riêng trên GNOME.

## Cài và chạy

```bash
sudo apt install ./qownnotes-team_24.12.7+team3_amd64.deb
dpkg-query -W -f='${Version}\n' qownnotes-team
/usr/bin/QOwnNotes
```

Gói xung đột/thay thế `qownnotes` upstream vì dùng cùng executable và desktop entry. Đọc kế hoạch APT trước khi xác nhận. Dùng thư mục ghi chú thử khi demo. Các bản sao lưu kiểm tra được giữ trên VM, không tự xóa dữ liệu ghi chú.

## Bằng chứng và khả năng tái tạo

- [Biên bản nghiệm thu](NGHIEM_THU_2026-12-12.md) phân biệt kiểm thử trực tiếp, ảnh người dùng và kết quả lịch sử.
- Log build, rebuild, packaging, lifecycle và clean Ubuntu nằm trong `reports/acceptance/` ở bản làm việc; các trích đoạn cần bàn giao được lưu trong `docs/acceptance/`.
- [BUILD.md](../BUILD.md) có cách build và tạo staging mới.
- Script `acceptance-clean-ubuntu.sh` chỉ chạy trong container dùng riêng cho nghiệm thu.
- Nguồn gốc/giấy phép: [PROJECT_ORIGIN.md](../PROJECT_ORIGIN.md), [LICENSE](../LICENSE). Giữ ghi công upstream và giấy phép thư viện.

Các file slide, kịch bản thuyết trình và báo cáo đang soạn là phần việc tài liệu tiếp theo. Không cần làm lại build hoặc đóng gói nếu chỉ thay các tài liệu đó.
