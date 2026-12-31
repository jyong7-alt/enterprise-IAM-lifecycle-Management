$ErrorActionPreference = "Stop"

$ReportFolder = "C:\IAM-Portfolio\Stage5\Lesson3\Reports"
$ReportFile = Join-Path $ReportFolder "Entra-ID-Group-Membership-Audit.csv"

if (!(Test-Path $ReportFolder)) {
    New-Item -ItemType Directory -Path $ReportFolder -Force |
        Out-Null
}

if (-not (Get-MgContext)) {
    Write-Host "Please connect to Microsoft Graph first." -ForegroundColor Yellow
    exit
}

$Groups = Get-MgGroup -All -Property Id,DisplayName,Description

$Audit = foreach ($Group in $Groups) {

    $Members = Get-MgGroupMember -GroupId $Group.Id -All

    if ($Members) {
        foreach ($Member in $Members) {

            [PSCustomObject]@{
                GroupName         = $Group.DisplayName
                GroupId           = $Group.Id
                MemberDisplayName = $Member.AdditionalProperties["displayName"]
                MemberUPN         = $Member.AdditionalProperties["userPrincipalName"]
                MemberObjectId    = $Member.Id
            }
        }
    }
    else {
        [PSCustomObject]@{
            GroupName         = $Group.DisplayName
            GroupId           = $Group.Id
            MemberDisplayName = "No members"
            MemberUPN         = ""
            MemberObjectId    = ""
        }
    }
}

$Audit | Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Group membership audit completed." -ForegroundColor Green
Write-Host "Groups audited: $($Groups.Count)"
Write-Host "Report saved to: $ReportFile"