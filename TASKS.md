# Phân công chi tiết: Customize and Rebuild QOwnNotes trên Ubuntu

> Cập nhật chốt kỹ thuật 13/12/2026: bản bàn giao team3 đã qua các kiểm tra tại [BAN_GIAO_TEAM3.md](docs/BAN_GIAO_TEAM3.md). Danh sách bên dưới là kế hoạch ban đầu, không phải trạng thái hiện tại. Giai đoạn tiếp theo tập trung slide và báo cáo; không bổ sung tính năng mới.

> Nhóm 4 người, tập trung làm project (báo cáo làm sau).
> Mỗi người sở hữu một mảng riêng để hạn chế chờ nhau và xung đột code.

## 0. Tổng quan

| Người | Vai trò | Nhánh Git | Sản phẩm chính |
|---|---|---|---|
| Người 1 | Môi trường, build, Git, tích hợp, đóng gói | `main`, `dev`, `release` | VM + BUILD.md + bản build + file `.deb` |
| Người 2 | Tính năng A: đếm từ / thời gian đọc | `feature/wordcount` | Status bar hiển thị số từ, ký tự, thời gian đọc + tùy chọn Settings |
| Người 3 | Tính năng B: mẫu ghi chú (template) hoặc ghim ghi chú | `feature/template` | Chọn mẫu khi tạo ghi chú mới (hoặc nút ghim) |
| Người 4 | Branding, theme, tiếng Việt, cấu hình mặc định | `feature/branding` | Bản mang dấu ấn nhóm: tên, icon, theme, dịch |

**Lưu ý chung về mã nguồn** (cần đối chiếu với phiên bản thực tế trong repo, vì tên file/hàm có thể khác):
- Mã nguồn chính nằm trong thư mục `src/`.
- Cửa sổ chính: `src/mainwindow.cpp`, `src/mainwindow.h`, `src/mainwindow.ui`.
- Hộp thoại cài đặt: `src/dialogs/settingsdialog.*`.
- Lớp ghi chú: `src/entities/note.*`.
- Bản dịch: các file `.ts` trong `src/languages/`.
- Cách tìm nhanh: dùng `grep -rn "từ khóa" src/` (ví dụ `statusBar`, `createNewNote`).
- Cách build (qmake hay cmake, Qt5 hay Qt6) phụ thuộc phiên bản: đọc tài liệu build trong repo hoặc tại qownnotes.org trước khi chạy.

---

## 1. Người 1: Môi trường, build, Git, tích hợp, đóng gói

### 1.1 Mục tiêu
Làm sao cả nhóm có môi trường chạy được trong vòng 1 đến 2 ngày, giữ cho nhánh `dev` luôn build được, và cuối cùng tạo ra gói `.deb` cài được.

### 1.2 Danh sách task

**Giai đoạn 1: Dựng môi trường (Ngày 1 đến 2, ưu tiên cao nhất, cả nhóm đang chờ)**

- [ ] Tạo VM Ubuntu LTS (VirtualBox hoặc VMware). Cấu hình khuyến nghị: 4 GB RAM trở lên, 4 vCPU, 30 GB đĩa trở lên.
- [ ] Cài công cụ cơ bản: `git`, `build-essential`, `cmake`/`qmake`, Qt dev packages (Qt Base, Qt Tools, Qt SVG, Qt WebSockets, Qt Declarative/QML... theo tài liệu build), Qt Creator, Qt Designer, Qt Linguist.
- [ ] Fork repo `pbek/QOwnNotes` về tài khoản GitHub của nhóm.
- [ ] Clone kèm submodule: `git clone --recurse-submodules <url-fork>`.
- [ ] Build bản gốc lần đầu, chạy thử, chụp màn hình phiên bản gốc (để làm ảnh "trước").
- [ ] Ghi lại chính xác các lệnh đã chạy thành công vào `BUILD.md`, kèm danh sách package và các lỗi gặp phải cùng cách sửa.
- [ ] Viết `setup.sh` cài dependency tự động (không bắt buộc nhưng giúp ba bạn kia tiết kiệm thời gian).
- [ ] Xuất snapshot hoặc file OVA của VM đã cài sẵn môi trường, chia sẻ cho cả nhóm.

**Giai đoạn 2: Thiết lập Git (Ngày 2 đến 3)**

- [ ] Tạo nhánh `dev` từ `main`.
- [ ] Tạo sẵn nhánh `feature/wordcount`, `feature/template`, `feature/branding`.
- [ ] Bật bảo vệ nhánh `main` và `dev` (chỉ merge qua Pull Request).
- [ ] Viết quy ước commit ngắn trong `CONTRIBUTING.md` (ví dụ: `feat:`, `fix:`, `ui:`, `i18n:`, `docs:`).
- [ ] Tạo bảng công việc (GitHub Projects hoặc Trello) với 4 cột: To do, Doing, Review, Done.

**Giai đoạn 3: Tích hợp (Ngày 3 đến 11)**

- [ ] Mỗi 2 đến 3 ngày: review PR, merge vào `dev`.
- [ ] Sau mỗi lần merge: pull, build lại, chạy thử nhanh (mở app, tạo ghi chú, mở Settings).
- [ ] Xử lý xung đột, đặc biệt ở `mainwindow.cpp`, `mainwindow.h`, `mainwindow.ui`, `settingsdialog.*`, file `.pro`/`CMakeLists.txt`.
- [ ] Hỗ trợ ba bạn khi kẹt build (mục tiêu phản hồi trong vài giờ).
- [ ] Thử đóng gói bản gốc sớm để phát hiện vấn đề đóng gói trước khi có bản custom.

**Giai đoạn 4: Đóng gói và phát hành (Ngày 12 đến 14)**

- [ ] Tạo gói `.deb`: dùng thư mục `debian/` (nếu repo có sẵn thì tận dụng) hoặc `dpkg-deb` thủ công.
- [ ] Đảm bảo gói có: file thực thi, file `.desktop`, icon, file bản dịch `.qm`.
- [ ] Thử `sudo dpkg -i` và `sudo apt remove` trên một VM sạch (không có môi trường build).
- [ ] Kiểm tra: app xuất hiện trong menu ứng dụng, mở được, icon đúng, ngôn ngữ đúng.
- [ ] Tag release (ví dụ `v1.0-custom`) và đính kèm file `.deb` trên GitHub Releases.
- [ ] (Tùy chọn) Làm AppImage nếu còn thời gian.

### 1.3 Tiêu chí hoàn thành
- Bất kỳ ai làm theo `BUILD.md` đều build được trên VM sạch.
- Nhánh `dev` và `main` luôn build thành công.
- File `.deb` cài và gỡ được trên Ubuntu sạch.

### 1.4 Sản phẩm bàn giao
`BUILD.md`, `setup.sh` (nếu có), VM/OVA, repo đã thiết lập, file `.deb`, release tag.

---

## 2. Người 2: Tính năng A, đếm từ và thời gian đọc

### 2.1 Mục tiêu
Hiển thị trên thanh trạng thái (status bar) số từ, số ký tự và thời gian đọc ước tính của ghi chú đang mở, cập nhật theo thời gian thực. Có tùy chọn bật/tắt trong Settings.

### 2.2 Danh sách task

**Bước 1: Tìm hiểu code (Ngày 1 đến 2)**

- [ ] Cài môi trường theo `BUILD.md` của Người 1 và build được bản gốc.
- [ ] Tìm trong `mainwindow.cpp` nơi xử lý status bar (grep `statusBar`, `showMessage`, `QLabel` trên status bar).
- [ ] Tìm nơi nội dung ghi chú thay đổi (signal `textChanged` của editor, hàm xử lý khi chuyển ghi chú).
- [ ] Vẽ sơ đồ ngắn (giấy hoặc draw.io) luồng: người dùng gõ chữ, signal phát ra, hàm xử lý chạy, status bar cập nhật. Dùng cho báo cáo sau này.

**Bước 2: Cài đặt tính năng (Ngày 3 đến 7)**

- [ ] Tạo nhánh `feature/wordcount` từ `dev`.
- [ ] Viết hàm đếm trong hàm/phương thức riêng (ví dụ `updateWordCountLabel()`), tách khỏi code cũ để giảm xung đột:
  - Số từ: tách theo khoảng trắng, bỏ chuỗi rỗng.
  - Số ký tự: có/không tính khoảng trắng (chọn một cách và ghi rõ).
  - Thời gian đọc: số từ / 200 (từ/phút), làm tròn lên, tối thiểu "< 1 phút".
- [ ] Thêm `QLabel` vào status bar để hiển thị, ví dụ: `1.234 từ | 7.890 ký tự | ~7 phút đọc`.
- [ ] Kết nối signal để label cập nhật khi gõ chữ và khi đổi ghi chú.
- [ ] Tối ưu: với ghi chú rất dài, cân nhắc dùng `QTimer` đợi 200 đến 300 ms sau lần gõ cuối rồi mới đếm (debounce).

**Bước 3: Settings (Ngày 6 đến 9)**

- [ ] Thêm checkbox "Hiển thị bộ đếm từ trên thanh trạng thái" vào hộp thoại Settings (`settingsdialog.ui`, `settingsdialog.cpp`).
- [ ] Lưu và đọc giá trị bằng `QSettings` (đặt tên key rõ ràng, ví dụ `showWordCount`, mặc định `true`).
- [ ] Khi bật/tắt: label hiện/ẩn ngay, không cần khởi động lại app.
- [ ] (Tùy chọn) Cho chỉnh tốc độ đọc (từ/phút) trong Settings.

**Bước 4: Kiểm tra (Ngày 9 đến 11)**

- [ ] Ghi chú rỗng: hiển thị 0 từ, không lỗi.
- [ ] Ghi chú rất dài (vài chục nghìn từ): app không bị giật.
- [ ] Tiếng Việt có dấu, emoji, code block, link Markdown.
- [ ] Chuyển qua lại nhiều ghi chú: số liệu đúng theo từng ghi chú.
- [ ] Tắt/bật trong Settings, khởi động lại app: trạng thái được giữ.
- [ ] Tạo PR vào `dev`, kèm ảnh chụp màn hình và mô tả file đã sửa.

**Bước 5: Chuỗi cần dịch**

- [ ] Gửi Người 4 danh sách chuỗi mới (đã bọc `tr()`) để dịch sang tiếng Việt.

### 2.3 Tiêu chí hoàn thành
- Số liệu đúng, cập nhật theo thời gian thực, không làm chậm khi gõ.
- Tùy chọn Settings hoạt động và được lưu.
- Không làm hỏng chức năng cũ của status bar.

### 2.4 Sản phẩm bàn giao
Nhánh `feature/wordcount` đã merge, ảnh chụp màn hình, danh sách file đã sửa, danh sách chuỗi cần dịch.

---

## 3. Người 3: Tính năng B, mẫu ghi chú (hoặc ghim ghi chú)

### 3.1 Mục tiêu
Cho phép người dùng chọn mẫu có sẵn khi tạo ghi chú mới (họp, việc cần làm, nhật ký). Nếu thấy tính năng này quá nhẹ, làm thêm hoặc thay bằng chức năng ghim ghi chú (xem 3.3).

### 3.2 Hướng template: danh sách task

**Bước 1: Tìm hiểu code (Ngày 1 đến 2)**

- [ ] Cài môi trường theo `BUILD.md` và build bản gốc.
- [ ] Tìm hàm tạo ghi chú mới trong `mainwindow.cpp` (grep `createNewNote`, `on_action_New_note_triggered`, `newNote`...).
- [ ] Tìm cách ghi chú được tạo nội dung ban đầu (tiêu đề, text mặc định).
- [ ] Xem lớp `Note` trong `src/entities/note.*` để hiểu cách lưu file `.md`.

**Bước 2: Cài đặt (Ngày 3 đến 7)**

- [ ] Tạo nhánh `feature/template` từ `dev`.
- [ ] Thiết kế 3 mẫu Markdown, lưu thành chuỗi trong code hoặc file resource:
  - Mẫu **Họp**: tiêu đề, ngày, người tham dự, nội dung, việc cần làm.
  - Mẫu **Việc cần làm**: danh sách checkbox `- [ ]`.
  - Mẫu **Nhật ký**: ngày hôm nay, tâm trạng, điều đã làm, điều biết ơn.
- [ ] Hỗ trợ biến thay thế đơn giản, ví dụ `{{date}}` thay bằng ngày hiện tại.
- [ ] Thêm giao diện chọn mẫu: menu con "Ghi chú mới từ mẫu" hoặc hộp thoại nhỏ chọn mẫu (`QMenu`/`QInputDialog`/dialog riêng).
- [ ] Giữ nguyên hành vi "Ghi chú mới" mặc định (không chọn mẫu thì như cũ).
- [ ] Viết logic trong hàm riêng (ví dụ `createNoteFromTemplate()`), commit nhỏ, thường xuyên.

**Bước 3: Settings và tinh chỉnh (Ngày 7 đến 9)**

- [ ] (Tùy chọn) Thêm vào Settings: mẫu mặc định khi tạo ghi chú mới.
- [ ] (Tùy chọn) Cho phép người dùng chỉnh nội dung mẫu.

**Bước 4: Kiểm tra (Ngày 9 đến 11)**

- [ ] Tạo ghi chú từ từng mẫu: nội dung đúng, ngày thay đúng.
- [ ] Tên file ghi chú hợp lệ, không trùng tên gây ghi đè.
- [ ] Ghi chú tạo xong xuất hiện trong danh sách, mở và sửa được.
- [ ] Tạo ghi chú thường vẫn hoạt động như cũ.
- [ ] Tạo PR vào `dev`, kèm ảnh chụp màn hình.

**Bước 5: Chuỗi cần dịch**

- [ ] Gửi Người 4 danh sách chuỗi mới để dịch.

### 3.3 Hướng ghim (tùy chọn hoặc thay thế)

- [ ] Thêm nút/menu "Ghim ghi chú".
- [ ] Lưu trạng thái ghim (ví dụ trong `QSettings` theo đường dẫn file, hoặc trong cơ sở dữ liệu của app nếu phù hợp với kiến trúc hiện tại).
- [ ] Sắp xếp danh sách: ghi chú đã ghim luôn ở đầu.
- [ ] Hiển thị biểu tượng ghim cạnh tên ghi chú.
- [ ] Kiểm tra: ghim, bỏ ghim, khởi động lại app, đổi thư mục ghi chú.

### 3.4 Lưu ý phối hợp
- Người 2 và Người 3 cùng đụng `mainwindow.cpp`: viết code trong hàm riêng, `git pull --rebase origin dev` mỗi ngày, PR nhỏ và thường xuyên.
- Nếu cần thêm nút vào `mainwindow.ui`, báo trước cho Người 4 (người chỉnh giao diện) để thống nhất ai sửa file `.ui`.

### 3.5 Tiêu chí hoàn thành
- Tạo ghi chú từ mẫu hoạt động ổn định, không ảnh hưởng chức năng cũ.
- Code gọn, nằm trong hàm riêng, dễ đọc.

### 3.6 Sản phẩm bàn giao
Nhánh `feature/template` đã merge, ảnh chụp màn hình, danh sách file đã sửa, danh sách chuỗi cần dịch.

---

## 4. Người 4: Branding, theme, tiếng Việt, cấu hình mặc định

### 4.1 Mục tiêu
Biến bản build thành "sản phẩm của nhóm": tên, icon, màu sắc, ngôn ngữ và cấu hình mặc định khác bản gốc, nhưng vẫn tôn trọng giấy phép GPL.

### 4.2 Danh sách task

**Bước 1: Khảo sát (Ngày 1 đến 2)**

- [ ] Cài môi trường theo `BUILD.md` và build bản gốc.
- [ ] Liệt kê các nơi hiển thị tên ứng dụng: tiêu đề cửa sổ, About, file `.desktop`, tên file thực thi, metadata (grep chuỗi `QOwnNotes` trong `src/` và các file `.desktop`/`.appdata`).
- [ ] Liệt kê nơi dùng icon: icon app, icon tray, icon About, icon trong `.desktop`.
- [ ] Tìm hiểu cơ chế theme/stylesheet của app và `QSS` (Qt Style Sheets).
- [ ] Chụp ảnh bản gốc làm ảnh "trước".

**Bước 2: Branding (Ngày 3 đến 6)**

- [ ] Tạo nhánh `feature/branding` từ `dev`.
- [ ] Chọn tên mới cho bản custom (ví dụ "QOwnNotes - <Tên nhóm> Edition").
- [ ] Đổi tên hiển thị ở tiêu đề cửa sổ, About, file `.desktop`.
- [ ] Thiết kế/thay icon (SVG và PNG các kích thước 16, 32, 48, 64, 128, 256), cập nhật file resource `.qrc`.
- [ ] **Giữ nguyên ghi công**: trong About và README ghi rõ "Dựa trên QOwnNotes của Patrizio Bekerle, giấy phép GPL", giữ nguyên file LICENSE.
- [ ] Tránh đổi tên nội bộ quá sâu (tên class, namespace, đường dẫn cấu hình) vì dễ gây lỗi build và xung đột merge với bạn khác. Chỉ đổi phần hiển thị.

**Bước 3: Theme và giao diện (Ngày 4 đến 8)**

- [ ] Tạo bộ màu sáng/tối riêng bằng QSS hoặc chỉnh bảng màu editor.
- [ ] Chỉnh font mặc định (ví dụ font dễ đọc cho tiếng Việt).
- [ ] Nếu cần chỉnh toolbar/menu bằng Qt Designer (`mainwindow.ui`): chỉ sửa sau khi thống nhất với Người 2 và 3, commit riêng, merge sớm.
- [ ] Chụp ảnh sau cho từng thay đổi.

**Bước 4: Tiếng Việt (Ngày 6 đến 11)**

- [ ] Mở `src/languages/QOwnNotes_vi.ts` bằng Qt Linguist (nếu chưa có, tạo từ file `.ts` có sẵn bằng `lupdate`).
- [ ] Hoàn thiện các chuỗi chưa dịch, ưu tiên menu chính, Settings, hộp thoại thường gặp.
- [ ] Biên dịch ra `.qm` bằng `lrelease`, kiểm tra app hiển thị đúng tiếng Việt, không lỗi font.
- [ ] Nhận danh sách chuỗi mới từ Người 2 và Người 3, chạy lại `lupdate` rồi dịch bổ sung (hẹn họp ngắn giữa kỳ để đồng bộ).
- [ ] Kiểm tra chuỗi dài làm vỡ layout (nút, label bị cắt chữ).

**Bước 5: Cấu hình mặc định (Ngày 8 đến 11)**

- [ ] Đặt mặc định cho lần chạy đầu: ngôn ngữ tiếng Việt, theme riêng, font, bật bộ đếm từ.
- [ ] Kiểm tra lần chạy đầu bằng cách xóa thư mục cấu hình của app trên VM (sao lưu trước) rồi mở lại.

**Bước 6: Kiểm tra cuối (Ngày 12 đến 14)**

- [ ] Kiểm tra toàn bộ giao diện trên bản `.deb` do Người 1 tạo: tên, icon trong menu, About, ngôn ngữ, theme.
- [ ] Tạo bộ ảnh so sánh trước/sau.

### 4.3 Tiêu chí hoàn thành
- Tên, icon, theme khác bản gốc và nhất quán ở mọi nơi.
- Tiếng Việt hiển thị đầy đủ, không vỡ layout.
- Ghi công tác giả gốc và license được giữ nguyên.

### 4.4 Sản phẩm bàn giao
Nhánh `feature/branding` đã merge, file `.qm` tiếng Việt, bộ icon, bộ ảnh trước/sau.

---

## 5. Lịch tổng hợp (khoảng 2 tuần, co giãn theo hạn của nhóm)

| Giai đoạn | Người 1 | Người 2 | Người 3 | Người 4 |
|---|---|---|---|---|
| Ngày 1 đến 2 | Dựng VM, build gốc, `BUILD.md` | Cài môi trường, đọc code status bar | Cài môi trường, đọc code tạo ghi chú | Cài môi trường, khảo sát branding/QSS |
| Ngày 3 đến 7 | Thiết lập Git, review, thử đóng gói bản gốc | Code đếm từ | Code template/ghim | Branding + theme |
| Ngày 8 đến 11 | Merge `dev`, build lại | Settings, test, PR | Hoàn thiện, test, PR | Dịch tiếng Việt, cấu hình mặc định |
| Ngày 12 đến 14 | Đóng gói `.deb`, kiểm tra cuối, tag release | Sửa bug | Sửa bug | Kiểm tra bản `.deb`, ảnh trước/sau |

## 6. Quy tắc chung

1. Không commit trực tiếp vào `main`. Mọi thay đổi qua Pull Request vào `dev`, ít nhất 1 người review.
2. Commit nhỏ, thường xuyên, message rõ ràng (`feat:`, `fix:`, `ui:`, `i18n:`).
3. Mỗi sáng `git pull --rebase origin dev` trước khi làm tiếp.
4. Họp 15 phút mỗi 2 đến 3 ngày: đã xong gì, đang kẹt gì, cần ai giúp.
5. Kẹt build hơn 30 phút thì báo ngay Người 1.
6. Mỗi PR phải kèm ảnh chụp màn hình và danh sách file đã sửa. Cuối dự án chỉ cần gom lại để viết báo cáo.
7. Mọi chuỗi giao diện mới phải bọc `tr()` để Người 4 dịch được.

## 7. Checklist nghiệm thu cuối

- [ ] Build thành công trên VM Ubuntu sạch theo `BUILD.md`.
- [ ] Tính năng A hoạt động và có tùy chọn Settings.
- [ ] Tính năng B hoạt động, không hỏng chức năng cũ.
- [ ] Tên, icon, theme, tiếng Việt đã áp dụng.
- [ ] File `.deb` cài và gỡ được.
- [ ] Ghi công tác giả gốc và license GPL được giữ nguyên.
- [ ] Đã tag release và đính kèm file `.deb`.
