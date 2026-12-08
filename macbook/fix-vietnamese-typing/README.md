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
3. Nếu Secure Input đang bật: chỉ cách nhả theo đúng app đang giữ. App thường (trình duyệt, app có ô mật khẩu): hỏi có tắt app đó không. Màn hình đăng nhập `loginwindow`: hỏi có khóa màn hình ngay không (mở khóa lại bằng mật khẩu). Terminal/iTerm: chỉ cách tắt "Secure Keyboard Entry", không tắt terminal. Mặc định là **Không**, chỉ làm khi bạn gõ `y`. Script không tự gõ phím, không xin thêm quyền.

## Cài đặt trên MacBook (kèm alias `fixkeyvi`)

Dán dòng này vào Terminal:

```sh
mkdir -p ~/bin && curl -fsSL https://raw.githubusercontent.com/arecavn/mini-tools/main/macbook/fix-vietnamese-typing/fix-vietnamese-typing.sh -o ~/bin/fix-vietnamese-typing.sh && chmod +x ~/bin/fix-vietnamese-typing.sh && (grep -q "alias fixkeyvi=" ~/.zshrc || echo "alias fixkeyvi='~/bin/fix-vietnamese-typing.sh'" >> ~/.zshrc) && source ~/.zshrc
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
Secure Input: ON, held by /Applications/Google Chrome.app/... (pid 812)
Quit that app to release it (unsaved work in it is lost)? [y/N] y
Quit pid 812 - try typing now; run fixkeyvi again if still stuck
```

Hay gặp nhất: chính Terminal/iTerm đang bật **Secure Keyboard Entry** (trong menu của app). Script sẽ nói thẳng điều này.

Nếu mở khóa xong vẫn bị kẹt (ví dụ Secure Input do chính màn hình đăng nhập `loginwindow` giữ), lúc đó mới cần Log Out.

<details>
<summary><b>Secure Input là gì, khi nào bị bật?</b> (dành cho ai muốn hiểu sâu)</summary>

**Secure Input** (chế độ nhập bảo mật) là tính năng của macOS chống "nghe lén" bàn phím: khi bật, macOS không cho app nào khác đọc phím bạn gõ, để mật khẩu không bị app lạ ghi lại.

Bộ gõ tiếng Việt (OpenKey, EVKey, GoTiengViet) hoạt động bằng cách đọc từng phím bạn gõ rồi đổi `aa` thành `â`. Secure Input chặn việc đọc phím này, nên bộ gõ "câm": gõ Telex/VNI ra nguyên chữ không dấu. Tiện ích gõ tắt (TextExpander, Alfred snippets, Raycast…) cũng bị chặn theo cùng lý do.

**Bật lên khi nào** (bình thường là đúng, chỉ trong lúc đó):
- Con trỏ đang ở ô mật khẩu: trang đăng nhập trên trình duyệt, ô mật khẩu của app, hộp thoại `sudo`.
- Terminal / iTerm bật **Secure Keyboard Entry** (trong menu của app): bật là giữ luôn, đến khi tắt.
- Trình quản lý mật khẩu (1Password, Bitwarden…), app ngân hàng, VPN khi đang nhập mật khẩu.
- Màn hình khóa và màn hình đăng nhập của macOS (`loginwindow`).

**Vì sao bị kẹt:** app phải tự tắt Secure Input khi bạn rời ô mật khẩu. Nếu app quên tắt, bị treo, hoặc ô mật khẩu bị ẩn đi khi vẫn đang được chọn, chế độ này còn bật mãi, và bộ gõ không gõ được dấu dù bạn đã sang app khác.

**Tự kiểm tra bằng tay:**

```sh
ioreg -l -w 0 | grep kCGSSessionSecureInputPID
```

Không ra gì = đang tắt. Ra một số = đang bật, số đó là mã tiến trình (pid) của app giữ nó; xem tên app bằng `ps -p <số đó>`.

Tài liệu của Apple: [Technical Note TN2150: Using Secure Event Input Fairly](https://developer.apple.com/library/archive/technotes/tn2150/_index.html)

</details>

---

## English

Vietnamese typing (Telex / VNI with OpenKey, EVKey, GoTiengViet) suddenly stops adding accents on your MacBook / macOS? Usually another app has left **Secure Input** on, which blocks every input method. This script restarts only your input app, tells you which app holds Secure Input, and offers to quit that app or lock the screen to release it (asks first, default No; no keystrokes sent, no extra permissions) — in under 3 seconds, with all your other apps left as they were. The install command above also adds the alias `fixkeyvi`, so next time the fix is one word away.
