# MacBook gõ tiếng Việt không được — sửa bằng 1 lệnh

Đang gõ bình thường thì OpenKey / EVKey / GoTiengViet tự nhiên "đơ", chỉ ra chữ không dấu. Khởi động lại app thường **không** ăn thua, vì thủ phạm hay là **Secure Input** (chế độ nhập bảo mật): một app khác (ô mật khẩu trong trình duyệt, Terminal, 1Password, app ngân hàng…) bật nó rồi không tắt, macOS chặn mọi bộ gõ.

## Trước đây vs giờ

| | Trước đây: mò từng bước | Giờ: gõ `fixkeyvi` |
|---|---|---|
| Thao tác | Tắt/bật lại OpenKey → vẫn đơ → đổi bộ gõ qua lại → Google "macbook không gõ được tiếng việt" → đóng từng app nghi ngờ → khởi động lại máy | 1 lệnh, tự làm hết |
| Biết vì sao lỗi | Không — đoán mò | Biết ngay app nào đang giữ Secure Input |
| Thời gian | 10–30 phút, nhiều khi phải restart máy, mất hết cửa sổ đang mở | Vài giây, không cần restart |

Script này sẽ:
1. Khởi động lại bộ gõ đang chạy (OpenKey, EVKey hoặc GoTiengViet).
2. Kiểm tra Secure Input có bị kẹt không, và **chỉ đích danh app đang giữ nó**.
3. Hỏi có khóa màn hình không — mở khóa lại là Secure Input được nhả ra.

## Cài đặt trên MacBook — kèm alias `fixkeyvi`

Dán 1 dòng này vào Terminal:

```sh
mkdir -p ~/bin && curl -fsSL https://raw.githubusercontent.com/arecavn/mini-tools/main/macbook/fix-vietnamese-typing/fix-vietnamese-typing.sh -o ~/bin/fix-vietnamese-typing.sh && chmod +x ~/bin/fix-vietnamese-typing.sh && echo "alias fixkeyvi='~/bin/fix-vietnamese-typing.sh'" >> ~/.zshrc && source ~/.zshrc
```

Từ giờ, mỗi lần bộ gõ đơ: mở Terminal, gõ `fixkeyvi`, Enter. Xong.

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

Vietnamese input (OpenKey, EVKey, GoTiengViet) suddenly stops working on a MacBook (macOS)? Usually another app left **Secure Input** on, which blocks every input method. This script restarts your input app, names the app holding Secure Input, and offers a screen lock to release it. The install line above also adds the alias `fixkeyvi`, so the fix is one word away next time.
