# MacBook gõ tiếng Việt không được — sửa bằng 1 lệnh

Đang gõ bình thường thì OpenKey / EVKey / GoTiengViet tự nhiên "đơ", chỉ ra chữ không dấu. Khởi động lại app thường **không** ăn thua, vì thủ phạm hay là **Secure Input** (chế độ nhập bảo mật): một app khác (ô mật khẩu trong trình duyệt, Terminal, 1Password, app ngân hàng…) bật nó rồi không tắt, macOS chặn mọi bộ gõ.

## Trước đây vs giờ

Cách chắc ăn xưa nay là **Log Out rồi đăng nhập lại** — sửa được, nhưng đắt:

| | Trước: Log Out → đăng nhập lại | Giờ: gõ `fixkeyvi` |
|---|---|---|
| Thời gian | Vài phút: đóng hết app, đăng nhập, chờ mở lại từng app | **Dưới 3 giây** (đo thực tế: 2,5 giây) |
| App đang mở | Bị đóng hết, phải mở lại, mở lại tab, file | **Còn nguyên**, đúng trạng thái đang làm |
| Việc đang chạy (tải file, build, script, cuộc gọi…) | Bị ngắt, phải chạy lại từ đầu | **Vẫn chạy tiếp**, không bị đụng tới |
| Biết vì sao lỗi | Không | Biết ngay app nào đang giữ Secure Input |

Script chỉ khởi động lại đúng **bộ gõ** (OpenKey/EVKey/GoTiengViet) — mọi app khác không bị chạm vào:
1. Khởi động lại bộ gõ.
2. Kiểm tra Secure Input có bị kẹt không, và **chỉ đích danh app đang giữ nó**.
3. Nếu kẹt: hỏi có khóa màn hình không — mở khóa lại là Secure Input được nhả ra, app vẫn còn nguyên.

## Cài đặt trên MacBook — kèm alias `fixkeyvi`

Dán 1 dòng này vào Terminal:

```sh
mkdir -p ~/bin && curl -fsSL https://raw.githubusercontent.com/arecavn/mini-tools/main/macbook/fix-vietnamese-typing/fix-vietnamese-typing.sh -o ~/bin/fix-vietnamese-typing.sh && chmod +x ~/bin/fix-vietnamese-typing.sh && echo "alias fixkeyvi='~/bin/fix-vietnamese-typing.sh'" >> ~/.zshrc && source ~/.zshrc
```

Từ giờ, mỗi lần bộ gõ đơ: mở Terminal, gõ `fixkeyvi`, Enter. Xong.

## Alias hoạt động thế nào? (giải thích cho ai cũng hiểu)

Giống **lưu số điện thoại vào danh bạ**: thay vì nhớ cả dãy số, bạn chỉ cần gọi "Mẹ".

- **Script** = một tờ hướng dẫn ghi sẵn các bước sửa lỗi (file `fix-vietnamese-typing.sh`, nằm trong thư mục `~/bin` của bạn). Máy đọc và làm theo từng bước, nhanh và không quên bước nào.
- **Alias** = cái tên tắt `fixkeyvi` trỏ tới tờ hướng dẫn đó. Gõ `fixkeyvi` = bảo máy "làm theo tờ hướng dẫn kia".
- **`~/.zshrc`** = cuốn danh bạ của Terminal. Lệnh cài ghi thêm 1 dòng vào đây, nên mở Terminal lúc nào cũng nhận ra `fixkeyvi`.

Lệnh cài ở trên làm đúng 4 việc: tạo thư mục `~/bin` → tải script về → cho phép script chạy → ghi alias vào danh bạ.

## Ví dụ

```
$ fixkeyvi
OpenKey restarted
Secure Input: STUCK, held by /Applications/Google Chrome.app/... (pid 812)
Tip: close that app's password field, or quit the app.
Lock screen to release it? [y/N] y
```

Hiếm khi vẫn kẹt sau khi mở khóa → lúc đó mới cần Log Out.

---

## English

Vietnamese input (OpenKey, EVKey, GoTiengViet) suddenly stops working on a MacBook (macOS)? Usually another app left **Secure Input** on, which blocks every input method. This script restarts your input app, names the app holding Secure Input, and offers a screen lock to release it. The install line above also adds the alias `fixkeyvi`, so the fix is one word away next time.
