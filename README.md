# Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-b2b-goods-sale-contract` | **Giấy phép:** MIT

Soạn thảo Hợp đồng mua bán hàng hóa thương mại B2B theo Luật Thương mại 2005 và Bộ luật Dân sự 2015, bảo vệ chặt chẽ quyền lợi về quy cách hàng hóa, chuyển rủi ro giao nhận, nghiệm thu, thanh toán và phạt vi phạm.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 5 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp mua hoặc bán nguyên vật liệu, hàng hóa thương mại, thiết bị sản xuất số lượng lớn hoặc giao hàng nhiều đợt.
- Cần hợp đồng khung (Master Sale Agreement) kết hợp đơn đặt hàng (PO) từng đợt.
- Cần quy định rõ điều kiện giao hàng, chuyển giao quyền sở hữu/rủi ro, kiểm tra chất lượng và bảo hành hàng hóa.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-b2b-goods-sale-contract` để thực hiện: Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thương mại 36/2005/QH11 (điều khoản mua bán hàng hóa, giao hàng, kiểm tra, phạt vi phạm tối đa 8%).
- Bộ luật Dân sự 91/2015/QH13 (chuyển quyền sở hữu, chuyển rủi ro, bồi thường thiệt hại, lãi chậm trả).
- Nghị định 70/2025/NĐ-CP sửa đổi NĐ 123/2020/NĐ-CP (thời điểm xuất hóa đơn GTGT khi chuyển giao quyền sở hữu/sử dụng hàng hóa).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin Bên Mua & Bên Bán** | Tên pháp nhân, MST, địa chỉ trụ sở, người đại diện theo pháp luật hoặc người được ủy quyền (kèm số Giấy UQ). |
| **Danh mục hàng hóa & Tiêu chuẩn** | Tên hàng, mã SKU, quy cách, xuất xứ, đơn vị tính, số lượng, đơn giá, thuế suất GTGT. |
| **Địa điểm & Phương thức giao nhận** | Giao tại kho Bên Bán hay kho Bên Mua, chi phí bốc xếp/vận chuyển, thời gian giao hàng. |
| **Phương thức thanh toán** | Tạm ứng, thanh toán theo đợt, công nợ (Net 15/30/45 ngày), điều kiện hồ sơ thanh toán. |
| **Bảo hành & Đổi trả** | Thời hạn bảo hành, thời hạn khiếu nại số lượng/chất lượng sau giao hàng. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin Bên Mua & Bên Bán": "<Tên pháp nhân, MST, địa chỉ trụ sở, người đại di>",
  "Danh mục hàng hóa & Tiêu chuẩn": "<Tên hàng, mã SKU, quy cách, xuất xứ, đơn vị tính>",
  "Địa điểm & Phương thức giao nhận": "<Giao tại kho Bên Bán hay kho Bên Mua, chi phí bố>",
  "Phương thức thanh toán": "<Tạm ứng, thanh toán theo đợt, công nợ (Net 15/30>",
  "Bảo hành & Đổi trả": "<Thời hạn bảo hành, thời hạn khiếu nại số lượng/c>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác minh tư cách pháp lý và thẩm quyền ký kết
  - Kiểm tra MST, người đại diện theo pháp luật trên Giấy ĐKDN; nếu ký thay phải yêu cầu Giấy ủy quyền hợp lệ.
  - Xác định loại hợp đồng: Hợp đồng trọn gói một lần hay Hợp đồng nguyên tắc kèm Phụ lục/PO từng đợt.

### Bước 2: Quy định chi tiết hàng hóa, tiêu chuẩn chất lượng và đóng gói
  - Lập bảng danh mục hàng hóa chi tiết (hoặc Phụ lục 01), nêu rõ tiêu chuẩn kỹ thuật, CO/CQ (nếu có) và bao bì đóng gói.
  - Quy định dung sai số lượng (nếu là hàng rời/nông sản/thép) và xử lý hàng thừa/thiếu khi giao nhận.

### Bước 3: Thiết kế điều khoản Giao nhận, Chuyển rủi ro và Nghiệm thu
  - Quy định rõ thời điểm chuyển giao quyền sở hữu và chuyển rủi ro mất mát/hư hỏng hàng hóa (tại kho giao hay tại kho nhận sau khi ký Biên bản giao nhận).
  - Tách bạch kiểm tra ngoại quan/số lượng tại thời điểm giao (ký Biên bản giao nhận) và kiểm tra chất lượng ẩn (thời hạn khiếu nại 03-07 ngày làm việc).

### Bước 4: Xây dựng điều khoản Giá, Thanh toán và Hóa đơn GTGT
  - Ghi rõ đơn giá đã bao gồm hay chưa bao gồm thuế GTGT, phí vận chuyển, bốc xếp.
  - Liệt kê bộ chứng từ thanh toán bắt buộc (Hóa đơn GTGT điện tử hợp lệ, Biên bản giao nhận có chữ ký, CO/CQ) và thời điểm xuất hóa đơn khớp thời điểm bàn giao.

### Bước 5: Cài đặt chế tài Phạt vi phạm, Bồi thường và Giải quyết tranh chấp
  - Quy định mức phạt vi phạm tối đa 8% giá trị phần nghĩa vụ hợp đồng bị vi phạm theo Điều 301 Luật Thương mại 2005.
  - Quy định rõ lãi suất chậm thanh toán, quyền tạm ngừng giao hàng nếu Bên Mua quá hạn thanh toán, và cơ quan giải quyết tranh chấp (Tòa án hoặc VIAC).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Trần phạt vi phạm hợp đồng thương mại: Tối đa 8% giá trị phần nghĩa vụ bị vi phạm (Điều 301 Luật Thương mại 2005).
- Lãi suất chậm trả: Theo thỏa thuận nhưng không vượt quá lãi suất nợ quá hạn trung bình trên thị trường tại thời điểm thanh toán (Điều 306 Luật Thương mại 2005).
- Nếu giữ quyền sở hữu cho đến khi thanh toán đủ (bảo lưu quyền sở hữu), cần ghi rõ thành điều khoản riêng và quy định trách nhiệm bảo quản hàng của Bên Mua.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đặt mức phạt vi phạm 10%-15% hoặc trên tổng giá trị hợp đồng, vượt trần 8% phần nghĩa vụ vi phạm nên bị Tòa án/Trọng tài tuyên vô hiệu phần vượt.
- [!] Không tách biệt thời điểm giao nhận vật lý và thời điểm nghiệm thu chất lượng, dẫn đến mất quyền khiếu nại lỗi kỹ thuật ẩn.
- [!] Thiếu điều khoản xử lý khi Bên Mua từ chối nhận hàng không có lý do chính đáng (chi phí lưu kho, vận chuyển hoàn trả).

### Checklist đầu ra bắt buộc
- [ ] Bản thảo Hợp đồng mua bán hàng hóa B2B hoàn chỉnh các điều khoản pháp lý và thương mại.
- [ ] Bảng danh mục hàng hóa, quy cách và tiến độ giao hàng (Phụ lục mẫu).
- [ ] Điều khoản chuyển rủi ro, kiểm tra chất lượng và bộ chứng từ thanh toán rõ ràng.
- [ ] Chế tài phạt vi phạm tuân thủ trần 8% Luật Thương mại 2005.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-b2b-goods-sale-contract.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-b2b-goods-sale-contract` (Windows) hoặc `~/.gemini/config/plugins/ctr-b2b-goods-sale-contract` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-b2b-goods-sale-contract/` vào `.agents/skills/ctr-b2b-goods-sale-contract` hoặc `.claude/skills/ctr-b2b-goods-sale-contract`.

### Cấu trúc tệp trong Repository
```text
ctr-b2b-goods-sale-contract/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-b2b-goods-sale-contract/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
