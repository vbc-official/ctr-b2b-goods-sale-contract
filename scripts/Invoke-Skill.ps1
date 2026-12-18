<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-b2b-goods-sale-contract.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-b2b-goods-sale-contract'
)

$ErrorActionPreference = 'Stop'
$SkillId = '104'
$SkillSlug = 'ctr-b2b-goods-sale-contract'
$RepoUrl = 'https://github.com/vbc-official/ctr-b2b-goods-sale-contract.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin Bên Mua & Bên Bán'; Detail = 'Tên pháp nhân, MST, địa chỉ trụ sở, người đại diện theo pháp luật hoặc người được ủy quyền (kèm số Giấy UQ).' },
    @{ Field = 'Danh mục hàng hóa & Tiêu chuẩn'; Detail = 'Tên hàng, mã SKU, quy cách, xuất xứ, đơn vị tính, số lượng, đơn giá, thuế suất GTGT.' },
    @{ Field = 'Địa điểm & Phương thức giao nhận'; Detail = 'Giao tại kho Bên Bán hay kho Bên Mua, chi phí bốc xếp/vận chuyển, thời gian giao hàng.' },
    @{ Field = 'Phương thức thanh toán'; Detail = 'Tạm ứng, thanh toán theo đợt, công nợ (Net 15/30/45 ngày), điều kiện hồ sơ thanh toán.' },
    @{ Field = 'Bảo hành & Đổi trả'; Detail = 'Thời hạn bảo hành, thời hạn khiếu nại số lượng/chất lượng sau giao hàng.' }
)
$Checklist = @(
    'Bản thảo Hợp đồng mua bán hàng hóa B2B hoàn chỉnh các điều khoản pháp lý và thương mại.',
    'Bảng danh mục hàng hóa, quy cách và tiến độ giao hàng (Phụ lục mẫu).',
    'Điều khoản chuyển rủi ro, kiểm tra chất lượng và bộ chứng từ thanh toán rõ ràng.',
    'Chế tài phạt vi phạm tuân thủ trần 8% Luật Thương mại 2005.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Hợp đồng mua bán hàng hóa B2B chặt chẽ điều khoản giao nhận'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
