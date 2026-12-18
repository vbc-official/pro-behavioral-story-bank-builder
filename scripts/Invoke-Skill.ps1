<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-behavioral-story-bank-builder.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-behavioral-story-bank-builder'
)

$ErrorActionPreference = 'Stop'
$SkillId = '479'
$SkillSlug = 'pro-behavioral-story-bank-builder'
$RepoUrl = 'https://github.com/vbc-official/pro-behavioral-story-bank-builder.git'

$RequiredInputs = @(
    @{ Field = 'Career History & Key Projects'; Detail = 'Summary of 5-8 notable projects, incidents, launches, or team challenges from the past 3-5 years.' },
    @{ Field = 'Target Role & Seniority'; Detail = 'Role title and level to calibrate expected scope (individual execution vs. cross-team influence).' },
    @{ Field = 'Target Company Values (Optional)'; Detail = 'Specific leadership principles or competencies emphasized by the target employer.' },
    @{ Field = 'Challenging Themes'; Detail = 'Specific question types the candidate struggles with (e.g., conflict with a manager, missed deadline, ambiguity).' }
)
$Checklist = @(
    '6-8 complete STAR+L stories formatted for quick pre-interview review.',
    'Story-to-Competency mapping matrix covering major behavioral themes.',
    '90-second spoken summary hooks and anticipated follow-up probe responses.',
    'List of 5 thoughtful reverse-interview questions to ask hiring managers.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Building a Reusable STAR Behavioral Interview Story Bank'
            Category = 'Career, Productivity & Creator'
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
