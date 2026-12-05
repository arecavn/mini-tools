# MacBook không gõ được tiếng Việt: sửa bằng 1 lệnh

Đang gõ thì mất dấu: gõ Telex `vieejt` vẫn ra `vieejt`, gõ VNI `thu73 lai5` vẫn ra `thu73 lai5`, thay vì "việt", "thử lại". Bạn có thể đang gặp đúng lỗi này nếu từng tìm:

- "macbook không gõ được tiếng việt", "mac không gõ được dấu"
- "openkey không gõ được", "evkey bị lỗi trên mac", "gotiengviet không hoạt động"
- "gõ telex / vni bị mất dấu", "bộ gõ tiếng việt bị đơ macOS"
- "secure input macos", "vietnamese input not working mac"

Đang gõ bình thường thì OpenKey / EVKey / GoTiengViet đột nhiên không gõ được dấu. Khởi động lại bộ gõ thường không có tác dụng, vì nguyên nhân hay nằm ở **Secure Input** (chế độ nhập bảo mật của macOS): một app khác (ô mật khẩu trên trình duyệt, Terminal, 1Password, app ngân hàng…) bật chế độ này nhưng không tắt, nên macOS chặn mọi bộ gõ.

## Trước đây và bây giờ

Cách thường dùng là **Log Out rồi đăng nhập lại**. Cách này sửa được, nhưng mất thời gian và phải đóng hết app:

| | Trước: Log Out, đăng nhập lại | Giờ: gõ `fixkeyvi` |
|---|---|---|
| Thời gian | Vài phút: đóng app, đăng nhập, mở lại từng app | **Dưới 3 giây** (đo thực tế: 2,5 giây) |
| App đang mở | Bị đóng hết, phải mở lại app, tab, file | **Giữ nguyên** như đang làm |
| Việc đang chạy (tải file, build, script, cuộc gọi…) | Bị ngắt, phải chạy lại từ đầu | **Vẫn chạy tiếp** |
| Nguyên nhân | Không biết | Biết ngay app nào đang giữ Secure Input |

Script chỉ khởi động lại **bộ gõ**, không động đến app khác:
1. Khởi động lại bộ gõ đang dùng (OpenKey, EVKey hoặc GoTiengViet).
2. Kiểm tra Secure Input có đang bị kẹt không, và cho biết **app nào đang giữ nó**.
3. Nếu bị kẹt: hỏi bạn có muốn khóa màn hình không. Mở khóa lại là Secure Input được nhả ra, app vẫn giữ nguyên.

## Cài đặt trên MacBook (kèm alias `fixkeyvi`)

Dán dòng này vào Terminal:

```sh
mkdir -p ~/bin && curl -fsSL https://raw.githubusercontent.com/arecavn/mini-tools/main/macbook/fix-vietnamese-typing/fix-vietnamese-typing.sh -o ~/bin/fix-vietnamese-typing.sh && chmod +x ~/bin/fix-vietnamese-typing.sh && echo "alias fixkeyvi='~/bin/fix-vietnamese-typing.sh'" >> ~/.zshrc && source ~/.zshrc
```

Từ đó, mỗi khi không gõ được tiếng Việt: mở Terminal, gõ `fixkeyvi` rồi Enter.

## Alias hoạt động thế nào?

Giống như **lưu số điện thoại vào danh bạ**: thay vì nhớ cả dãy số, bạn chỉ cần bấm gọi "Mẹ".

- **Script** là bản hướng dẫn ghi sẵn các bước sửa lỗi (file `fix-vietnamese-typing.sh` trong thư mục `~/bin`). Máy làm theo từng bước, nhanh và không sót bước nào.
- **Alias** là tên tắt `fixkeyvi` trỏ tới bản hướng dẫn đó. Gõ `fixkeyvi` nghĩa là bảo máy chạy script.
- **`~/.zshrc`** là danh bạ của Terminal. Lệnh cài thêm 1 dòng vào đây, nên lần nào mở Terminal cũng dùng được `fixkeyvi`.

Lệnh cài ở trên làm 4 việc: tạo thư mục `~/bin`, tải script về, cho phép script chạy, rồi thêm alias vào `~/.zshrc`.

## Ví dụ

```
$ fixkeyvi
OpenKey restarted
Secure Input: STUCK, held by /Applications/Google Chrome.app/... (pid 812)
Tip: close that app's password field, or quit the app.
Lock screen to release it? [y/N] y
```

Nếu mở khóa xong vẫn bị kẹt (ví dụ Secure Input do chính màn hình đăng nhập `loginwindow` giữ), lúc đó mới cần Log Out.

---

## English

Vietnamese typing (Telex / VNI with OpenKey, EVKey, GoTiengViet) suddenly stops adding accents on your MacBook / macOS? Usually another app has left **Secure Input** on, which blocks every input method. This script restarts only your input app, tells you which app holds Secure Input, and offers a screen lock to release it — in under 3 seconds, with all your other apps left as they were. The install command above also adds the alias `fixkeyvi`, so next time the fix is one word away.
