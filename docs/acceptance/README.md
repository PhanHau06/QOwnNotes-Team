# Bằng chứng nghiệm thu team3

- `qownnotes-acceptance-26DvZqTf-summary.txt`: bản trích log build đầy đủ, có hash của log gốc.
- `qownnotes-acceptance-26DvZqTf-rebuild-dr5mQtx9-summary.txt`: build tăng dần bản sửa lỗi tên mẫu trong thư mục con.
- `qownnotes-acceptance-26DvZqTf-package-84yhW4zT.log`: gói team3, hash binary, hash bản vá, file gói và dependency.
- `qownnotes-lifecycle-RPRS6w04.log`: gỡ/cài lại trên VM Ubuntu, dữ liệu 40 file/liên kết giữ nguyên.
- `qownnotes-clean-ubuntu-20261213.log`: container Ubuntu 20.04 mới, không toolchain, cài runtime/startup English/gỡ/cài lại, CLEAN_UBUNTU_RESULT=0.
- `SHA256SUMS`: hash các file bằng chứng trong thư mục này.

Image container: `ubuntu@sha256:8feb4d8ca5354def3d8fce243717141ce31e2c428701f6682bd2fafe15388214`. Container nghiệm thu đã dừng sau khi lưu log. Các container/dữ liệu khác không nằm trong phạm vi thử.

Kiểm thử GUI được ghi riêng trong [biên bản](../NGHIEM_THU_2026-12-12.md), phân biệt thao tác trực tiếp và xác nhận qua ảnh của người dùng. Log container là kiểm tra dependency/khởi động offscreen, không phải chứng cứ tương tác trên desktop VM sạch.
