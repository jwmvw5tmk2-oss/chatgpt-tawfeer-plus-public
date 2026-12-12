param(
    [Parameter(Mandatory)][string]$Draft,
    [Parameter(Mandatory)][string]$Facts
)
$ErrorActionPreference = 'Stop'
$body = Get-Content -LiteralPath $Draft -Raw -Encoding utf8
$values = @(Get-Content -LiteralPath $Facts -Encoding utf8 | Where-Object { $_.Trim() })
if (-not $body -or -not $values.Count) { throw 'Empty draft or reference' }
$issues = @()
foreach ($field in 'المهمة','شرط الإنجاز','الحالة','القرارات وأسبابها','الحقائق','المحاولات','القواعد','المعلق','AutoMode','ابدأ من') {
    if ($body -cnotmatch ('(?m)^' + [regex]::Escape($field) + ':[ \t]*\S')) {
        $issues += "Missing field: $field"
    }
}
if ($body.TrimEnd() -cnotmatch '(?m)^ابدأ من:[ \t]*\S[^\r\n]*\z') { $issues += 'Missing final action' }
for ($i = 0; $i -lt $values.Count; $i++) {
    $literal = [regex]::Escape($values[$i].Trim())
    if ($body -cnotmatch ('(?<![\p{L}\p{N}_])' + $literal + '(?![\p{L}\p{N}_])')) {
        $issues += "Check reference line $($i + 1)"
    }
}
if ($issues.Count) { throw ($issues -join ', ') }
Write-Output "Passed 10 fields and $($values.Count) references"
