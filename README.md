# QOwnNotes Team — đồ án Linux và mã nguồn mở

Tùy biến QOwnNotes v24.12.7 trên Ubuntu 20.04, Qt 5.12.8, GCC 9.4.
Bản bàn giao `24.12.7+team3` đã build, đóng gói, nâng cấp, gỡ/cài lại và mở từ launcher trên VM Ubuntu. Bộ đếm và mẫu ghi chú đã qua các ca nghiệm thu được ghi trong biên bản; lỗi tên mẫu trong thư mục con đã sửa.
Gói cũng đã qua kiểm tra dependency, khởi động offscreen bằng cấu hình mới tiếng Anh và gỡ/cài lại trong container Ubuntu 20.04 sạch, không có GCC/G++/qmake.

**Tải bản bàn giao:** [Release v24.12.7-team3](https://github.com/PhanHau06/QOwnNotes-Team/releases/tag/v24.12.7-team3), kèm gói `.deb` amd64 đã nghiệm thu.

- [Bản bàn giao team3 và phạm vi nghiệm thu](docs/BAN_GIAO_TEAM3.md)
- [Biên bản và bằng chứng nghiệm thu](docs/NGHIEM_THU_2026-12-12.md)

| Người | Phụ trách | Nhánh |
|---|---|---|
| 1 — PhanHau06 | Môi trường, Git, tích hợp, `.deb` | `chore/*`, `docs/*` |
| 2 | Đếm từ, ký tự, thời gian đọc | `feature/wordcount` |
| 3 | Mẫu ghi chú | `feature/template` |
| 4 | Branding, theme, icon và mặc định tiếng Anh | `feature/branding`, `feature/team-icons` |

- [Phân công chi tiết](PHAN_CONG.md)
- [Môi trường và build](BUILD.md)
- [Quy trình Git và PR](CONTRIBUTING.md)
- [Phạm vi dọn nguồn](CLEANUP.md)
- [Nguồn mã](PROJECT_ORIGIN.md)

## Bắt đầu trên Ubuntu

```bash
git clone --branch dev https://github.com/PhanHau06/QOwnNotes-Team.git
cd QOwnNotes-Team
bash scripts/setup-ubuntu.sh
bash scripts/build.sh
```

Mở executable `../build-QOwnNotes-Team/QOwnNotes` từ Terminal trong desktop Ubuntu.
Thư viện đã nhập trực tiếp trong `src/libraries/`; không cần cập nhật submodule.

## Cấu trúc

- `src/`: code, UI Qt, resource, bản dịch, thư viện, cấu hình build và Debian.
- `icons/`: SVG gốc và script sinh icon Ubuntu.
- `tests/`: mã kiểm thử.
- `scripts/`: công cụ môi trường, build và kiểm tra nguồn của nhóm.
- Các file Markdown: hướng dẫn và thông tin nguồn/giấy phép.

Không commit file build, executable, `.qm`, token hoặc dữ liệu ghi chú cá nhân.

## Ghi công

Dựa trên [QOwnNotes](https://github.com/pbek/QOwnNotes) của Patrizio Bekerle
và các cộng tác viên. Giữ [LICENSE](LICENSE), thông tin bản quyền và giấy phép
thư viện trong `src/libraries/`. Phần tùy biến nhóm được ghi qua commit và PR.
