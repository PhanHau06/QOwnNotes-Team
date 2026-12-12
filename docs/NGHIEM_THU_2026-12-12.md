# Biên bản nghiệm thu QOwnNotes Team — 12/12/2026

**Cập nhật gần nhất: 13/12/2026. Bản gói hiện tại: 24.12.7+team3.**

## Kết luận hiện tại

**Chốt nghiệm thu kỹ thuật team3 cho phạm vi bàn giao của nhóm.** Đã build, đóng gói, sửa/thử lại lỗi tên mẫu trong thư mục con, nâng cấp, gỡ/cài lại, đối chiếu 40 file/liên kết dữ liệu và mở lại từ launcher trên VM. Đã kiểm tra dependency, startup offscreen/mặc định English và vòng đời gói trong Ubuntu 20.04 container sạch không có toolchain. Nội dung mẫu chỉnh sửa được giữ qua tạo bản mới và khởi động lại; ghi chú 20.000 từ cập nhật sau chèn/Undo, không quan sát thấy treo trong ca thao tác đó. Đây là kiểm thử chức năng/phản hồi cơ bản, không phải benchmark độ trễ gõ liên tục hay thử mọi desktop. Kết quả thống kê chi tiết trước sửa dùng team2; ca hồi quy tên, chỉnh sửa/persistence và vòng đời gói dùng team3. Phần việc tiếp theo: slide và báo cáo.

## Bản mã nguồn được kiểm tra

- Nhánh làm việc: `codex/final-acceptance`, tạo từ `origin/dev`.
- Commit nền: `bbf5aefc0f41f1002eeba3ba77e08246c89ff0b5` (PR #18).
- `origin/main`: `e43730ba52d801aeb6ae12ac47ab2138f517d0c8`.
- Tại thời điểm kiểm tra, GitHub chưa có release, tag hoặc pull request đang mở.
- Thay đổi nghiệm thu chưa commit/push: sửa kiểm tra trùng tên theo active subfolder trong `src/mainwindow.cpp`; `scripts/package-deb.sh` mặc định `24.12.7+team3`, Maintainer `QOwnNotes Team`, mô tả tính năng tùy biến và giữ thay đổi bỏ yêu cầu tài nguyên tiếng Việt trên `dev`.

`dev` có các cập nhật icon và ngôn ngữ mới hơn, còn `main` có cập nhật metadata đóng gói. Hai nhánh cần được thống nhất sau khi bản ứng viên đạt kiểm thử. Không thể coi trạng thái một nhánh là bằng chứng toàn bộ sản phẩm đã phát hành.

## Kết quả thực hiện trong đợt này

| Hạng mục | Kết quả | Bằng chứng / giới hạn |
| --- | --- | --- |
| Kiểm tra đầu vào nguồn | Đạt | `scripts/verify-source.py`: 735 đầu vào tĩnh, 18 qmake project, 10 resource; không có gitlink |
| Cú pháp Bash | Đạt | `bash -n` cho setup-ubuntu, build, package-deb và ui-check |
| Định dạng bản vá | Đạt | `git diff --check` |
| Metadata script đóng gói | Đạt bước tạo gói | team3, amd64, Maintainer QOwnNotes Team; metadata và dependency đã ghi trong log đóng gói |
| Truy cập Ubuntu | Một phần | Đã đăng nhập desktop và mở Terminal; nhập lệnh tự động chưa xuất hiện trong guest; SSH chưa xác thực được |
| Build Qt5 bản hiện tại | Đạt | Log `reports/acceptance/qownnotes-acceptance-26DvZqTf.log`: BUILD PASSED, QOwnNotes 24.12.7, RESULT=0 |
| GUI và bộ đếm cơ bản | Đạt ca cơ bản theo ảnh và xác nhận người dùng | Ứng dụng mở được, menu tiếng Anh; sau khi xóa S thừa, `one two three` cho Ch 13, W 3, L 1, <1 min. Chưa hoàn tất các ca GUI còn lại |
| Bộ đếm xuống dòng và rỗng | Đạt theo xác nhận người dùng | Thêm Enter: Ch 14, W 3, L 2, <1 min; xóa hết: Ch 0, W 0, L 1, 0 phút |
| Ghi chú 200 từ và tốc độ đọc | Đạt theo chuỗi ảnh | QA-200-words hiển thị Ch 999, W 200, L 1, ~1 min; ảnh Settings xác nhận tốc độ 200. Đổi thành 50 cho ~4 min; sau thao tác khởi động lại do người dùng xác nhận, kiểm tra Settings trực tiếp thấy 50 |
| 201 từ, Unicode và khoảng trắng/tab | Đạt theo xác nhận người dùng | Người dùng báo tất cả đúng: QA-201-words Ch 1004, W 201, L 1, ~5 min tại tốc độ 50; QA-Unicode Ch 19, W 5, L 1, <1 min; QA-Whitespace Ch 15, W 3, L 2, <1 min. Ảnh trực tiếp xác nhận ca Whitespace |
| Ghi chú 20.000 từ | Đạt số liệu và phản hồi chức năng | Trên team3, chèn ngày tăng Ch 99999 lên 100009, W 20000, L 1; Undo trả về Ch 99999, ~400 min. Menu, chèn và Undo hoạt động, không quan sát thấy treo. Không đo benchmark độ trễ khi gõ liên tục |
| Bật/tắt thống kê và giữ tùy chọn sau khởi động lại | Đạt theo xác nhận thao tác và kiểm tra GUI | Có ảnh nhãn ẩn; sau hướng dẫn thoát/mở lại rồi bật nhãn, người dùng báo đã làm theo và gửi ảnh nhãn hiện lại. Khi tiếp tục thao tác trực tiếp, Settings / Interface / Editor xác nhận Reading speed=50 và nhãn thống kê đang bật |
| To-do và Journal, trùng tên và Cancel | Đạt khi thao tác trực tiếp GUI trên VM | Đã tạo To-do 2026-12-12 và To-do 2026-12-12 (2), mỗi bản có 3 checkbox; Journal cùng ngày và bản (2) đủ Date/Mood/What I did/Grateful for. Mở lại hai bản đầu vẫn đúng tên và nội dung mẫu. Mở hộp mẫu rồi Cancel không thêm ghi chú. Chưa thử bảo toàn nội dung chỉnh sửa bằng marker vì nhập chữ tự động chưa tới guest |
| Bảo toàn nội dung mẫu đã sửa và restart | Đạt trực tiếp trên team3 ngày 13/12 | Dùng Edit / Insert / Insert current time chèn 13/12/2026 vào To-do trong QA-Acceptance. Tạo To-do (2) rồi mở bản đầu, marker còn nguyên. Note / Quit, mở launcher lại, marker vẫn còn |
| Mẫu trong thư mục con | Lỗi team2 đã sửa, ca hồi quy đạt | Binary rebuild tạo To-do cơ sở/(2), Journal trong QA-Acceptance đúng. Bản cài team3 tạo To-do 2026-12-13 ở root rồi cùng tên trong QA-Acceptance đúng, không timestamp; đường dẫn riêng biệt |
| Tạo `.deb` | Đạt | Log package-84yhW4zT, team3, PACKAGE_RESULT=0; hash bản sao Windows khớp log Ubuntu |
| Nâng cấp `.deb` trên VM hiện tại | Đạt theo ảnh và log | team1 lên team2, sau đó team2 lên team3; dpkg-query xác nhận team3 |
| Gỡ / cài lại / dữ liệu | Đạt trên VM phát triển | Log qownnotes-lifecycle-RPRS6w04, LIFECYCLE_RESULT=0, binary hash OK, 40 file/liên kết giữ nguyên trước/sau |
| Launcher và mở GUI sau cài lại | Đạt thao tác trực tiếp | Show Applications / All trang 2 có icon nhóm và QOwnNotes_Team; nhấn launcher mở app với menu English và To-do trong QA-Acceptance còn nguyên |
| Dependency trên Ubuntu sạch | Đạt trong container riêng | Ubuntu 20.04 mới, không có gcc/g++/qmake, APT tự kéo runtime; --version, ldd, startup offscreen en và gỡ/cài lại đều đạt CLEAN_UBUNTU_RESULT=0. Log docs/acceptance/qownnotes-clean-ubuntu-20261213.log. GUI desktop dùng kết quả VM, không giả định container là VM desktop sạch |
| Nội dung mẫu đã chỉnh sửa | Đạt thao tác trực tiếp trên team3 | Chèn ngày 13/12/2026 vào To-do 2026-12-13 trong QA-Acceptance, tạo bản (2), mở lại bản đầu còn marker. Thoát hẳn và mở từ launcher, marker vẫn còn, bản (2) tách biệt |

## Bằng chứng có từ trước

Gói được tạo trong đợt này: `packages/qownnotes-acceptance-26DvZqTf/package-GD1r5Ak2/qownnotes-team_24.12.7+team2_amd64.deb`, 4.434.764 byte. SHA256: `0dcbd43aa8ce3c4cac92247fbf59609c0b7ca1afcb6c0e652e7ba812d8498914`. Log không báo thư viện `not found` trên máy build; điều này chưa thay thế thử dependency trên máy sạch. Gói khai báo Conflicts/Replaces với `qownnotes`, cần đọc kế hoạch APT khi cài. Gói chưa phải bản đã phát hành.

Người dùng đã cung cấp log APT nâng cấp thành công từ `24.12.7+team1` lên `24.12.7+team2`. Thông báo `N: Download is performed unsandboxed as root ... couldn't be accessed by user '_apt'` là thông báo về quyền đọc file gói trong HOME; trong log này APT đã cài đặt xong. Không tính lần nâng cấp này là thử cài trên máy sạch, thử GUI hoặc thử gỡ/cài lại.

Sau bước cài đặt, người dùng gửi ảnh ứng dụng đang mở với menu tiếng Anh và xác nhận ca thử `one two three` đạt Ch 13, W 3, L 1, <1 min sau khi xóa ký tự S thừa. Người dùng tiếp tục xác nhận hai ca thêm xuống dòng và xóa hết nội dung cho đúng kết quả hướng dẫn. Đây là kết quả người dùng xác nhận, không phải phép đo GUI tự động. Những ca Unicode, tốc độ đọc, ghi chú dài và lưu tùy chọn vẫn cần kiểm tra trên bản này.

- Người dùng đã build và mở ứng dụng trên Ubuntu; giao diện và About bằng tiếng Anh.
- Đã thử bộ đếm cơ bản, ba mẫu, ngày hiện tại, trùng tên Meeting, Cancel và lưu/mở lại ghi chú.
- `docs/screenshots/config-check.txt` ghi nhận cấu hình mới dùng `en`, giữ `de` cho người dùng đã chọn ngôn ngữ, kể cả khi chưa có notesPath.

Các kết quả này là lịch sử kiểm thử, không được đánh dấu thành kết quả chạy lại ngày 12/12.

## Các bước còn lại để chốt nghiệm thu

### Lỗi chặn nghiệm thu mới phát hiện: tên mẫu trong thư mục con

Thao tác trực tiếp trên team2: chọn QA-Acceptance rỗng, tạo mẫu To-do; root đã có `To-do 2026-12-12` và bản `(2)`. Kết quả sai: `To-do 2026-12-12 2026-12-12T23.43.37`. Đây là lỗi tên, không ghi nhận mất dữ liệu. Nguyên nhân: createNoteFromTemplate chọn tên theo active subfolder nhưng createNewNote kiểm tra tồn tại file ở root trước khi tạo trong active subfolder.

Đã sửa nguồn `src/mainwindow.cpp` để kiểm tra file trong đúng active subfolder. Default version gói tiếp theo đổi thành `24.12.7+team3`. Kiểm tra tĩnh và cú pháp script đạt. Build tăng dần đã thành công: REBUILD_RESULT=0, chạy --version trả QOwnNotes 24.12.7, log `qownnotes-acceptance-26DvZqTf-rebuild-dr5mQtx9.log`. Người dùng thoát bản cũ và mở binary build; kiểm thử trực tiếp To-do cơ sở/(2) và Journal trong QA-Acceptance đã đạt. Root vẫn có 30 ghi chú, thư mục con có 4 (bao gồm ghi chú timestamp từ lần tái hiện lỗi cũ); chuyển qua lại và mở To-do xác nhận status bar trỏ đúng từng đường dẫn. Không xóa ghi chú chứng minh lỗi cũ. Gói team2 và log cũ được giữ làm bằng chứng, không được tính thành gói sửa đã đạt.

Trong Ubuntu, chạy build tăng dần (có sao lưu binary và hai file nguồn cũ, không cần build lại toàn bộ):

```bash
bash /media/sf_finalterm/QOwnNotes-Team/scripts/acceptance-rebuild.sh "$HOME/qownnotes-acceptance-26DvZqTf"
```

Sau REBUILD_RESULT=0, chạy binary vừa build để thử lại: tạo To-do trong QA-Acceptance phải giữ tên cơ sở, lần tiếp theo dùng `(2)`, không thêm timestamp chỉ vì trùng tên ở root. Thử thêm Journal, chuyển root/thư mục con, ghi chú thường và mở lại dữ liệu. Chỉ đóng gói team3 sau khi ca hồi quy đạt.

Ca hồi quy nêu trên đã đạt. Bước tiếp theo là tạo gói từ binary đã sửa, không build lại:

```bash
PACKAGE_VERSION=24.12.7+team3 bash /media/sf_finalterm/QOwnNotes-Team/scripts/acceptance-package.sh "$HOME/qownnotes-acceptance-26DvZqTf"
```

Chờ PACKAGE_RESULT=0, kiểm tra hash/metadata rồi nâng cấp lên team3 và thử vòng đời cài đặt. Phiên bản upstream hiển thị trong cửa sổ vẫn là 24.12.7; team3 là version của gói Debian.

**Tạo gói team3 đã đạt:** log `qownnotes-acceptance-26DvZqTf-package-84yhW4zT.log` kết thúc PACKAGE_RESULT=0, metadata version 24.12.7+team3, architecture amd64, Maintainer QOwnNotes Team. Gói tại `packages/qownnotes-acceptance-26DvZqTf/package-84yhW4zT/qownnotes-team_24.12.7+team3_amd64.deb`. SHA256 `120f35f8bd7300052a207310da99052bc66fc98559ae057d09bd6218fe5d16f8` đã đối chiếu bản sao Windows với log Ubuntu. Chưa nâng cấp/cài/gỡ/cài lại team3.

**Cập nhật 13/12/2026, 00:01 (giờ Việt Nam): nâng cấp team3 đạt.** Ảnh Terminal người dùng xác nhận APT unpack team3 over team2, Setting up qownnotes-team (24.12.7+team3), xử lý trigger hoàn tất; dpkg-query trả `24.12.7+team3`. Thông báo N về quyền đọc của _apt không làm thất bại lần cài này. Tiếp theo phải chạy `/usr/bin/QOwnNotes` để thử sửa lỗi trên bản đã cài, sau đó gỡ/cài lại và kiểm tra dữ liệu. Chưa ghi nhận cài mới trên Ubuntu sạch.

**Kiểm thử GUI bản cài team3 ngày 13/12:** người dùng mở `/usr/bin/QOwnNotes`, sau đó kiểm thử trực tiếp tạo To-do 2026-12-13 tại root, rồi tạo To-do cùng ngày tại QA-Acceptance. Tên trong thư mục con đúng, không nối timestamp dù root có ghi chú trùng tên; status bar chỉ đúng đường dẫn QA-Acceptance/To-do 2026-12-13.md. Ngày hệ thống đã chuyển sang 13/12 và mẫu dùng đúng ngày mới. Đã thoát bằng Note / Quit, Terminal trở về dấu nhắc trước bước gỡ/cài lại.

Đã chuẩn bị `scripts/acceptance-lifecycle.sh` (cú pháp Bash đạt) và `scripts/acceptance-data.py` để sao lưu toàn bộ thư mục Notes-Test, so sánh SHA256 các file/đích symlink sau khi gỡ và cài lại, kiểm tra package version và hash binary trước/sau. Helper đã thử nhận diện dữ liệu giữ nguyên, sửa file và thêm file trên dữ liệu tạm; chưa chạy vòng đời APT. Script dùng `apt remove`, không purge/autoremove, giữ xác nhận tương tác của APT và nhập mật khẩu bởi người dùng. Đây là thử trên VM phát triển hiện tại, không phải Ubuntu sạch.

```bash
bash /media/sf_finalterm/QOwnNotes-Team/scripts/acceptance-lifecycle.sh "$HOME/qownnotes-acceptance-26DvZqTf/package-84yhW4zT/output/qownnotes-team_24.12.7+team3_amd64.deb"
```

Chỉ ghi nhận đạt khi log kết thúc LIFECYCLE_RESULT=0; sau đó mở GUI kiểm tra ghi chú và launcher sau cài lại.

**Vòng đời gói team3 đã đạt trên VM phát triển, ngày 13/12/2026:** log `qownnotes-lifecycle-RPRS6w04.log` và ảnh Terminal kết thúc LIFECYCLE_RESULT=0. Gói được gỡ rồi cài lại thành công, kiểm tra /usr/bin/QOwnNotes khớp hash trước khi gỡ, dữ liệu 40 file/liên kết giữ nguyên, chạy --version thành công. Bản sao lưu giữ tại `/home/phanthihau/qownnotes-lifecycle-RPRS6w04/notes-backup.tar.gz`. Cần mở GUI và launcher sau cài lại để xác nhận thao tác sử dụng cuối. Kết quả này không thay thế kiểm tra dependency trên Ubuntu sạch.

**Kiểm tra sau cài lại đã đạt:** thao tác trực tiếp Show Applications / All, trang 2 thấy icon nhóm và nhãn QOwnNotes_Team. Nhấn icon mở ứng dụng thành công, menu tiếng Anh, QA-Acceptance có 5 ghi chú, root có 31. To-do 2026-12-13 trong QA-Acceptance hiển thị đúng nội dung, đường dẫn và ba checkbox. Không cần nhập lại thư mục ghi chú; dữ liệu và thư mục đã giữ nguyên sau gỡ/cài lại.

### Đang thực hiện: bộ đếm nâng cao

Đã tạo dữ liệu thử bằng `scripts/create-acceptance-fixtures.py` trong `reports/acceptance-fixtures/notes/`, kèm `expected.json` bên ngoài thư mục notes. Dữ liệu đã được kiểm tra số ký tự/từ/dòng khi tạo; chưa phải kết quả chạy ứng dụng.

| Tệp thử | Ký tự | Từ | Dòng | 200 từ/phút | 50 từ/phút |
| --- | ---: | ---: | ---: | --- | --- |
| QA-200-words.md | 999 | 200 | 1 | ~1 min | ~4 min |
| QA-201-words.md | 1004 | 201 | 1 | ~2 min | ~5 min |
| QA-Unicode.md | 19 | 5 | 1 | <1 min | <1 min |
| QA-Whitespace.md | 15 | 3 | 2 | <1 min | <1 min |
| QA-20000-words.md | 99999 | 20000 | 1 | ~100 min | ~400 min |

Sau khi mở dữ liệu trong ứng dụng, kiểm tra hai tốc độ đọc, chuyển qua lại giữa ghi chú, bật/tắt nhãn và lưu cả hai tùy chọn qua khởi động lại. Kiểm tra ghi chú dài bằng thao tác gõ/xóa và ghi nhận độ phản hồi, không tự gán mức hiệu năng khi chưa đo. Dùng thư mục ghi chú thử, không thay nội dung ghi chú cá nhân.

### Quy trình build và đóng gói đã thực hiện

Trong Terminal Ubuntu, chạy:

```bash
bash /media/sf_finalterm/QOwnNotes-Team/scripts/acceptance-build.sh
```

Script đã kiểm tra cú pháp Bash. Nó tạo thư mục mới trong HOME, xuất mã nguồn đúng commit bằng `git archive` rồi áp dụng bản vá tracked chưa commit, build với JOBS=1 và chạy `--version` bằng cấu hình riêng. Không tự cài dependency, cài gói hoặc dùng cấu hình ghi chú cá nhân. Log được lưu tại `reports/acceptance/` trong thư mục chia sẻ, kèm commit, hash bản vá và mã thoát. Build thành công không tự động xác nhận GUI hoặc gói `.deb` đạt.

Lần chạy `CHu6usoE` xác nhận Ubuntu 20.04.4 x86_64, Qt 5.12.8, GCC 9.4 và đọc đúng commit nguồn; kết thúc RESULT=128 tại bước clone do Git từ chối ownership của đường dẫn `.git`. Đã thay clone bằng archive để không cần thêm ngoại lệ cho `.git`; chờ chạy lại bản sửa. Đây chưa phải lỗi biên dịch C++.

**Kết quả chạy lại:** `26DvZqTf` đã build thành công và chạy `--version` thành công, kết thúc RESULT=0 lúc 21:32 ngày 12/12/2026 (giờ Việt Nam). Binary: `/home/phanthihau/qownnotes-acceptance-26DvZqTf/build/QOwnNotes`. Không cần build lại để thực hiện bước đóng gói tiếp theo.

Đã chuẩn bị `scripts/acceptance-package.sh` và kiểm tra cú pháp Bash. Chạy trong Ubuntu:

```bash
bash /media/sf_finalterm/QOwnNotes-Team/scripts/acceptance-package.sh "$HOME/qownnotes-acceptance-26DvZqTf"
```

Script tạo staging riêng, gọi script đóng gói trong bản nguồn đã build, kiểm tra danh sách file, thư viện thiếu, giấy phép và desktop entry (nếu có công cụ), rồi sao chép gói vào `packages/` của thư mục chia sẻ. Không dùng sudo hoặc tự cài/gỡ package. Chỉ ghi nhận tạo gói đạt khi log kết thúc PACKAGE_RESULT=0; cài/gỡ và GUI cần kiểm thử riêng.

1. Đăng nhập Ubuntu và chuyển đúng bản ứng viên sang một thư mục riêng; dùng build directory mới để tránh chạy nhầm binary cũ.
2. Build bằng Qt5, lưu commit/bản vá và log build cùng kết quả nghiệm thu.
3. Bộ đếm: rỗng; `one two three` (13 ký tự, 3 từ, 1 dòng); xuống dòng (14 ký tự, 3 từ, 2 dòng); Unicode/emoji, khoảng trắng/tab, chuyển ghi chú; 200 từ ở 200 và 50 từ/phút; lưu tùy chọn sau khởi động lại; 20.000 từ và độ phản hồi khi gõ. Ghi rõ quy tắc ký tự Unicode đang áp dụng.
4. Mẫu: cả ba nội dung, ngày, trùng tên cho cả Meeting/To-do/Journal, Cancel không tạo ghi chú, thư mục con, ghi chú thường và dữ liệu sau khởi động lại.
5. Giao diện: cấu hình mới bằng tiếng Anh, không ghi đè lựa chọn ngôn ngữ sẵn có; About, icon ứng dụng/launcher, chế độ sáng/tối. Tray phụ thuộc hỗ trợ desktop, cần ghi rõ môi trường.
6. Tạo staging riêng từ đúng bản build; đóng gói team2. Kiểm tra metadata, dependency, file thực thi, desktop entry, icon, giấy phép; cài/chạy/gỡ/cài lại trên Ubuntu sạch hoặc snapshot phù hợp. Kiểm tra ghi chú người dùng còn nguyên sau gỡ gói.
7. Cập nhật hướng dẫn theo phiên bản cuối; thống nhất `dev` và `main`, tạo tag/release kèm gói và bằng chứng sau khi tất cả tiêu chí bắt buộc đạt.

Không ghi “100%” hoặc “đã phát hành” trước khi hoàn thành các bước trên. Tài liệu, slide chưa commit của người dùng được giữ nguyên trong đợt kiểm tra này.

## Chốt phạm vi kỹ thuật ngày 13/12/2026

Các câu “chưa chạy” trong phần diễn tiến phía trên ghi trạng thái tại thời điểm thực hiện. Bảng kết quả đầu tài liệu và bản bàn giao team3 là kết luận hiện tại. Đã bổ sung kiểm tra container sạch, nội dung mẫu qua restart và chỉnh sửa/Undo ghi chú dài. Không còn lỗi đã phát hiện nào chưa sửa trong phạm vi này. Không thêm tính năng mới; công việc tiếp theo tập trung slide và báo cáo. Tray theo desktop, hiệu năng benchmark và thử mọi distro không thuộc kết quả đã chứng minh.

Code, script và hồ sơ nghiệm thu đã commit/push. Mốc đồng bộ main/dev/codex-final-acceptance là `19ed7d6`, cập nhật atomic fast-forward thành công. Merge không làm đổi cây `src` hoặc script package so với commit team3 `e3b8924`; binary đã thử vẫn là bản nguồn đã nghiệm thu. Các câu “chưa commit/push” ở phần diễn tiến phía trên là trạng thái lịch sử trước khi chốt.

Đã tạo/push tag `v24.12.7-team3` tại `d80c165`, phát hành [GitHub Release](https://github.com/PhanHau06/QOwnNotes-Team/releases/tag/v24.12.7-team3), upload gói 4.434.860 byte. API GitHub trả digest `sha256:120f35f8bd7300052a207310da99052bc66fc98559ae057d09bd6218fe5d16f8`, khớp gói local và log Ubuntu. Chốt phần kỹ thuật, chuyển sang slide và báo cáo.
