# mini-tools

Các mẹo và tool nhỏ giúp giải quyết những vấn đề hay gặp hằng ngày. Mỗi tool cài bằng 1 dòng lệnh và có sẵn alias (tên tắt) để gọi nhanh.

*Small tips and tools for everyday problems. Each one installs with a single command and comes with a short alias.*

| Tool | Alias | Vấn đề | Trước → Giờ |
|---|---|---|---|
| [MacBook không gõ được tiếng Việt](macbook/fix-vietnamese-typing/) | `fixkeyvi` | OpenKey / EVKey / GoTiengViet đột nhiên không gõ được dấu (Telex, VNI ra chữ không dấu) | Log Out vài phút, đóng hết app → dưới 3 giây, app đang mở vẫn giữ nguyên |

## Alias: gõ 1 từ thay cho cả đoạn lệnh

Alias là tên tắt bạn đặt cho một lệnh dài. Mỗi tool ở đây đều cài sẵn alias, nên lần sau chỉ cần gõ `fixkeyvi` thay vì nhớ đường dẫn hay cả chuỗi lệnh. Tạo alias cho lệnh bạn hay dùng:

```sh
echo "alias gs='git status'" >> ~/.zshrc && source ~/.zshrc
```

- Đặt tên theo việc lệnh làm, dễ nhớ: `fixkeyvi` = fix keyboard tiếng Việt.
- Xem các alias đang có: gõ `alias`.
- Nếu dùng bash thay vì zsh: đổi `~/.zshrc` thành `~/.bashrc`.

Nếu thấy hữu ích, bạn cho repo 1 ⭐ nhé. Có mẹo hay muốn chia sẻ thì mở Issue hoặc Pull Request.

MIT License.
