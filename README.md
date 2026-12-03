# mini-tools

Mẹo và tool nhỏ, mỗi cái giải một chuyện phiền hằng ngày. Copy dùng ngay, không cần cài gì thêm.
*Small tips and tools, each fixing one everyday annoyance.*

| Tool | Alias | Nền tảng | Giải quyết |
|---|---|---|---|
| [MacBook gõ tiếng Việt không được](macbook/fix-vietnamese-typing/) | `fixkeyvi` | MacBook (macOS) | OpenKey / EVKey / GoTiengViet tự nhiên không gõ được dấu. Trước: 10–30 phút mò, hay phải restart máy. Giờ: vài giây, biết luôn app gây lỗi |

## Mẹo: alias — gõ 1 từ thay cho cả đoạn lệnh

Alias (tên tắt) là một từ ngắn bạn đặt cho một lệnh dài. Mỗi tool ở đây cài sẵn alias, nên lần sau chỉ cần gõ `fixkeyvi` thay vì nhớ đường dẫn hay chuỗi lệnh. Tự tạo alias cho lệnh bạn hay dùng:

```sh
echo "alias gs='git status'" >> ~/.zshrc && source ~/.zshrc
```

- Đặt tên dễ nhớ theo việc nó làm: `fixkeyvi` = fix key(board) vi(ệt).
- Xem lại các alias đang có: gõ `alias`.
- Dùng bash thay zsh: đổi `~/.zshrc` thành `~/.bashrc`.

Thấy hữu ích thì cho 1 ⭐, có mẹo hay thì mở Issue/PR nhé.

MIT License.
