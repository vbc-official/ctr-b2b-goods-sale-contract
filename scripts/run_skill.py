#!/usr/bin/env python3
"""Python runner and input validator for ctr-b2b-goods-sale-contract."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
