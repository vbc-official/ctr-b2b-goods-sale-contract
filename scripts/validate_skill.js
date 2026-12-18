#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "104",
  "slug": "ctr-b2b-goods-sale-contract",
  "title": "Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận",
  "description": "Soạn thảo Hợp đồng mua bán hàng hóa thương mại B2B theo Luật Thương mại 2005 và Bộ luật Dân sự 2015, bảo vệ chặt chẽ quyền lợi về quy cách hàng hóa, chuyển rủi ro giao nhận, nghiệm thu, thanh toán và phạt vi phạm.",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin Bên Mua & Bên Bán",
      "detail": "Tên pháp nhân, MST, địa chỉ trụ sở, người đại diện theo pháp luật hoặc người được ủy quyền (kèm số Giấy UQ)."
    },
    {
      "field": "Danh mục hàng hóa & Tiêu chuẩn",
      "detail": "Tên hàng, mã SKU, quy cách, xuất xứ, đơn vị tính, số lượng, đơn giá, thuế suất GTGT."
    },
    {
      "field": "Địa điểm & Phương thức giao nhận",
      "detail": "Giao tại kho Bên Bán hay kho Bên Mua, chi phí bốc xếp/vận chuyển, thời gian giao hàng."
    },
    {
      "field": "Phương thức thanh toán",
      "detail": "Tạm ứng, thanh toán theo đợt, công nợ (Net 15/30/45 ngày), điều kiện hồ sơ thanh toán."
    },
    {
      "field": "Bảo hành & Đổi trả",
      "detail": "Thời hạn bảo hành, thời hạn khiếu nại số lượng/chất lượng sau giao hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác minh tư cách pháp lý và thẩm quyền ký kết",
      "actions": [
        "Kiểm tra MST, người đại diện theo pháp luật trên Giấy ĐKDN; nếu ký thay phải yêu cầu Giấy ủy quyền hợp lệ.",
        "Xác định loại hợp đồng: Hợp đồng trọn gói một lần hay Hợp đồng nguyên tắc kèm Phụ lục/PO từng đợt."
      ]
    },
    {
      "stepTitle": "Quy định chi tiết hàng hóa, tiêu chuẩn chất lượng và đóng gói",
      "actions": [
        "Lập bảng danh mục hàng hóa chi tiết (hoặc Phụ lục 01), nêu rõ tiêu chuẩn kỹ thuật, CO/CQ (nếu có) và bao bì đóng gói.",
        "Quy định dung sai số lượng (nếu là hàng rời/nông sản/thép) và xử lý hàng thừa/thiếu khi giao nhận."
      ]
    },
    {
      "stepTitle": "Thiết kế điều khoản Giao nhận, Chuyển rủi ro và Nghiệm thu",
      "actions": [
        "Quy định rõ thời điểm chuyển giao quyền sở hữu và chuyển rủi ro mất mát/hư hỏng hàng hóa (tại kho giao hay tại kho nhận sau khi ký Biên bản giao nhận).",
        "Tách bạch kiểm tra ngoại quan/số lượng tại thời điểm giao (ký Biên bản giao nhận) và kiểm tra chất lượng ẩn (thời hạn khiếu nại 03-07 ngày làm việc)."
      ]
    },
    {
      "stepTitle": "Xây dựng điều khoản Giá, Thanh toán và Hóa đơn GTGT",
      "actions": [
        "Ghi rõ đơn giá đã bao gồm hay chưa bao gồm thuế GTGT, phí vận chuyển, bốc xếp.",
        "Liệt kê bộ chứng từ thanh toán bắt buộc (Hóa đơn GTGT điện tử hợp lệ, Biên bản giao nhận có chữ ký, CO/CQ) và thời điểm xuất hóa đơn khớp thời điểm bàn giao."
      ]
    },
    {
      "stepTitle": "Cài đặt chế tài Phạt vi phạm, Bồi thường và Giải quyết tranh chấp",
      "actions": [
        "Quy định mức phạt vi phạm tối đa 8% giá trị phần nghĩa vụ hợp đồng bị vi phạm theo Điều 301 Luật Thương mại 2005.",
        "Quy định rõ lãi suất chậm thanh toán, quyền tạm ngừng giao hàng nếu Bên Mua quá hạn thanh toán, và cơ quan giải quyết tranh chấp (Tòa án hoặc VIAC)."
      ]
    }
  ],
  "rules": [
    "Trần phạt vi phạm hợp đồng thương mại: Tối đa 8% giá trị phần nghĩa vụ bị vi phạm (Điều 301 Luật Thương mại 2005).",
    "Lãi suất chậm trả: Theo thỏa thuận nhưng không vượt quá lãi suất nợ quá hạn trung bình trên thị trường tại thời điểm thanh toán (Điều 306 Luật Thương mại 2005).",
    "Nếu giữ quyền sở hữu cho đến khi thanh toán đủ (bảo lưu quyền sở hữu), cần ghi rõ thành điều khoản riêng và quy định trách nhiệm bảo quản hàng của Bên Mua."
  ],
  "pitfalls": [
    "Đặt mức phạt vi phạm 10%-15% hoặc trên tổng giá trị hợp đồng, vượt trần 8% phần nghĩa vụ vi phạm nên bị Tòa án/Trọng tài tuyên vô hiệu phần vượt.",
    "Không tách biệt thời điểm giao nhận vật lý và thời điểm nghiệm thu chất lượng, dẫn đến mất quyền khiếu nại lỗi kỹ thuật ẩn.",
    "Thiếu điều khoản xử lý khi Bên Mua từ chối nhận hàng không có lý do chính đáng (chi phí lưu kho, vận chuyển hoàn trả)."
  ],
  "checklist": [
    "Bản thảo Hợp đồng mua bán hàng hóa B2B hoàn chỉnh các điều khoản pháp lý và thương mại.",
    "Bảng danh mục hàng hóa, quy cách và tiến độ giao hàng (Phụ lục mẫu).",
    "Điều khoản chuyển rủi ro, kiểm tra chất lượng và bộ chứng từ thanh toán rõ ràng.",
    "Chế tài phạt vi phạm tuân thủ trần 8% Luật Thương mại 2005."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
