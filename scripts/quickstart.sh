#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="104"
SKILL_SLUG="ctr-b2b-goods-sale-contract"
REPO_URL="https://github.com/vbc-official/ctr-b2b-goods-sale-contract.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin Bên Mua & Bên Bán" "Tên pháp nhân, MST, địa chỉ trụ sở, người đại diện theo pháp luật hoặc người được ủy quyền (kèm số Giấy UQ)."
  printf '  - %s: %s\n' "Danh mục hàng hóa & Tiêu chuẩn" "Tên hàng, mã SKU, quy cách, xuất xứ, đơn vị tính, số lượng, đơn giá, thuế suất GTGT."
  printf '  - %s: %s\n' "Địa điểm & Phương thức giao nhận" "Giao tại kho Bên Bán hay kho Bên Mua, chi phí bốc xếp/vận chuyển, thời gian giao hàng."
  printf '  - %s: %s\n' "Phương thức thanh toán" "Tạm ứng, thanh toán theo đợt, công nợ (Net 15/30/45 ngày), điều kiện hồ sơ thanh toán."
  printf '  - %s: %s\n' "Bảo hành & Đổi trả" "Thời hạn bảo hành, thời hạn khiếu nại số lượng/chất lượng sau giao hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản thảo Hợp đồng mua bán hàng hóa B2B hoàn chỉnh các điều khoản pháp lý và thương mại."
  printf '%s\n' "2. [ ] Bảng danh mục hàng hóa, quy cách và tiến độ giao hàng (Phụ lục mẫu)."
  printf '%s\n' "3. [ ] Điều khoản chuyển rủi ro, kiểm tra chất lượng và bộ chứng từ thanh toán rõ ràng."
  printf '%s\n' "4. [ ] Chế tài phạt vi phạm tuân thủ trần 8% Luật Thương mại 2005."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác minh tư cách pháp lý và thẩm quyền ký kết"
  printf '   - %s\n' "Kiểm tra MST, người đại diện theo pháp luật trên Giấy ĐKDN; nếu ký thay phải yêu cầu Giấy ủy quyền hợp lệ."
  printf '   - %s\n' "Xác định loại hợp đồng: Hợp đồng trọn gói một lần hay Hợp đồng nguyên tắc kèm Phụ lục/PO từng đợt."
  printf '%s\n' "2. Quy định chi tiết hàng hóa, tiêu chuẩn chất lượng và đóng gói"
  printf '   - %s\n' "Lập bảng danh mục hàng hóa chi tiết (hoặc Phụ lục 01), nêu rõ tiêu chuẩn kỹ thuật, CO/CQ (nếu có) và bao bì đóng gói."
  printf '   - %s\n' "Quy định dung sai số lượng (nếu là hàng rời/nông sản/thép) và xử lý hàng thừa/thiếu khi giao nhận."
  printf '%s\n' "3. Thiết kế điều khoản Giao nhận, Chuyển rủi ro và Nghiệm thu"
  printf '   - %s\n' "Quy định rõ thời điểm chuyển giao quyền sở hữu và chuyển rủi ro mất mát/hư hỏng hàng hóa (tại kho giao hay tại kho nhận sau khi ký Biên bản giao nhận)."
  printf '   - %s\n' "Tách bạch kiểm tra ngoại quan/số lượng tại thời điểm giao (ký Biên bản giao nhận) và kiểm tra chất lượng ẩn (thời hạn khiếu nại 03-07 ngày làm việc)."
  printf '%s\n' "4. Xây dựng điều khoản Giá, Thanh toán và Hóa đơn GTGT"
  printf '   - %s\n' "Ghi rõ đơn giá đã bao gồm hay chưa bao gồm thuế GTGT, phí vận chuyển, bốc xếp."
  printf '   - %s\n' "Liệt kê bộ chứng từ thanh toán bắt buộc (Hóa đơn GTGT điện tử hợp lệ, Biên bản giao nhận có chữ ký, CO/CQ) và thời điểm xuất hóa đơn khớp thời điểm bàn giao."
  printf '%s\n' "5. Cài đặt chế tài Phạt vi phạm, Bồi thường và Giải quyết tranh chấp"
  printf '   - %s\n' "Quy định mức phạt vi phạm tối đa 8% giá trị phần nghĩa vụ hợp đồng bị vi phạm theo Điều 301 Luật Thương mại 2005."
  printf '   - %s\n' "Quy định rõ lãi suất chậm thanh toán, quyền tạm ngừng giao hàng nếu Bên Mua quá hạn thanh toán, và cơ quan giải quyết tranh chấp (Tòa án hoặc VIAC)."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Trần phạt vi phạm hợp đồng thương mại: Tối đa 8% giá trị phần nghĩa vụ bị vi phạm (Điều 301 Luật Thương mại 2005)."
  printf '  * %s\n' "Lãi suất chậm trả: Theo thỏa thuận nhưng không vượt quá lãi suất nợ quá hạn trung bình trên thị trường tại thời điểm thanh toán (Điều 306 Luật Thương mại 2005)."
  printf '  * %s\n' "Nếu giữ quyền sở hữu cho đến khi thanh toán đủ (bảo lưu quyền sở hữu), cần ghi rõ thành điều khoản riêng và quy định trách nhiệm bảo quản hàng của Bên Mua."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
