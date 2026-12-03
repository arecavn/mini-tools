# fixkeyvi — Mac gõ tiếng Việt không được? Một lệnh là xong

Đang gõ bình thường thì OpenKey / EVKey / GoTiengViet tự nhiên "đơ", chỉ ra chữ không dấu. Khởi động lại app thường **không** ăn thua, vì thủ phạm hay là **Secure Input**: một app khác (ô mật khẩu trong trình duyệt, Terminal, 1Password, app ngân hàng…) bật chế độ nhập bảo mật rồi không tắt, macOS chặn mọi bộ gõ.

`fixkeyvi` sẽ:
1. Khởi động lại bộ gõ đang chạy (OpenKey, EVKey hoặc GoTiengViet).
2. Kiểm tra Secure Input có đang bị kẹt không, và **chỉ đích danh app đang giữ nó**.
3. Hỏi có khóa màn hình không — mở khóa lại là Secure Input được nhả ra.

## Cài đặt (macOS)

```sh
mkdir -p ~/bin && curl -fsSL https://raw.githubusercontent.com/arecavn/mini-tools/main/mac/fixkeyvi/fixkeyvi -o ~/bin/fixkeyvi && chmod +x ~/bin/fixkeyvi && grep -q 'HOME/bin' ~/.zshrc || echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
```

Mở Terminal mới rồi gõ: `fixkeyvi`

## Ví dụ

```
$ fixkeyvi
OpenKey restarted
Secure Input: STUCK, held by /Applications/Google Chrome.app/... (pid 812)
Tip: close that app's password field, or quit the app.
Lock screen to release it? [y/N] y
```

Vẫn kẹt sau khi mở khóa → menu Apple › Log Out (đăng xuất) là chắc chắn hết.

---

## English

Vietnamese input (OpenKey, EVKey, GoTiengViet) suddenly stops working on macOS? Usually another app left **Secure Input** on, which blocks every input method. `fixkeyvi` restarts your input app, names the app holding Secure Input, and offers a screen lock to release it. Install with the one-liner above, then run `fixkeyvi`.

MIT License.
