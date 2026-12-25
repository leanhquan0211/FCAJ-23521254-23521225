# PowerShell script to verify all AWS resources are deleted after terraform destroy.
# Read-only. Exit code: 0 = clean, 1 = resources left, 2 = could not check everything.

param(
    [string]$Prefix = "fcaj-",
    [string]$Region = "us-east-1"
)

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "   KIEM TRA DON DEP TAI NGUYEN AWS (PREFIX: $Prefix)   " -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

$script:leftovers = 0
$script:unchecked = 0

# Runs a read-only AWS CLI command. A failed command throws, so it is never mistaken for an empty list.
function Invoke-AwsQuery {
    param([string[]]$Arguments)

    $output = & aws @Arguments --region $Region --output json 2>&1
    $code = $LASTEXITCODE
    $errors = @($output | Where-Object { $_ -is [System.Management.Automation.ErrorRecord] })
    $text = (@($output | Where-Object { $_ -isnot [System.Management.Automation.ErrorRecord] }) -join "`n").Trim()
    if ($code -ne 0) {
        $message = ((($errors | ForEach-Object { $_.Exception.Message } | Where-Object { $_ -match '\S' -and $_ -notlike "System.Management.*" }) -join " ") -replace '\d{12}', '<account>').Trim()
        throw "AWS CLI loi (ma $code): $message"
    }
    if (-not $text -or $text -eq "null") { return }
    $parsed = ConvertFrom-Json $text
    foreach ($item in $parsed) { $item }
}

function Test-Name {
    param([string]$Name)
    return ($Name -like "$Prefix*" -or $Name -like "fcaj*")
}

function Check-Item {
    param(
        [string]$Name,
        [scriptblock]$CheckBlock
    )

    Write-Host ("Kiem tra " + $Name + "... ") -NoNewline
    try {
        $result = @(& $CheckBlock)
    } catch {
        Write-Host "[KHONG KIEM TRA DUOC]" -ForegroundColor Magenta
        Write-Host ("  -> " + $_.Exception.Message) -ForegroundColor Yellow
        $script:unchecked++
        return
    }
    if ($result.Count -eq 0) {
        Write-Host "[CLEAN]" -ForegroundColor Green
        return
    }
    Write-Host "[CON SOT]" -ForegroundColor Red
    Write-Host "  -> Phat hien tai nguyen chua don:" -ForegroundColor Yellow
    foreach ($item in $result) {
        Write-Host ("     * " + $item) -ForegroundColor Yellow
    }
    $script:leftovers += $result.Count
}

# 0. Without a valid AWS session nothing below can be trusted.
try {
    $arn = Invoke-AwsQuery @("sts", "get-caller-identity", "--query", "Arn")
    Write-Host ("Dang dung tai khoan: " + ($arn -split "[:/]")[-1] + " | Region: $Region")
    Write-Host ""
} catch {
    Write-Host "DUNG LAI: chua dang nhap AWS hoac phien da het han." -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Yellow
    Write-Host "CHUA kiem tra duoc gi. Dang nhap lai roi chay script nay lan nua." -ForegroundColor Yellow
    exit 2
}

# 1. DynamoDB
Check-Item "DynamoDB Tables" {
    Invoke-AwsQuery @("dynamodb", "list-tables", "--query", "TableNames") | Where-Object { Test-Name $_ }
}

# 2. Lambda Functions
Check-Item "Lambda Functions" {
    Invoke-AwsQuery @("lambda", "list-functions", "--query", "Functions[*].FunctionName") | Where-Object { Test-Name $_ }
}

# 3. API Gateway v2
Check-Item "API Gateway HTTP APIs" {
    Invoke-AwsQuery @("apigatewayv2", "get-apis", "--query", "Items[*].Name") | Where-Object { Test-Name $_ }
}

# 4. S3 Buckets
Check-Item "S3 Buckets" {
    Invoke-AwsQuery @("s3api", "list-buckets", "--query", "Buckets[*].Name") | Where-Object { Test-Name $_ }
}

# 5. CloudFront
Check-Item "CloudFront Distributions" {
    Invoke-AwsQuery @("cloudfront", "list-distributions", "--query", "DistributionList.Items[*]") |
        Where-Object { $_.Comment -like "*$Prefix*" -or $_.Comment -like "*fcaj*" } |
        ForEach-Object { $_.Id + " - " + $_.Comment + " [" + $_.Status + "]" }
}

# 6. CloudWatch Logs
Check-Item "CloudWatch Log Groups" {
    Invoke-AwsQuery @("logs", "describe-log-groups", "--log-group-name-prefix", "/aws/lambda/fcaj", "--query", "logGroups[*].logGroupName")
}

# 7. CloudWatch Dashboards
Check-Item "CloudWatch Dashboards" {
    Invoke-AwsQuery @("cloudwatch", "list-dashboards", "--query", "DashboardEntries[*].DashboardName") | Where-Object { Test-Name $_ }
}

# 8. CloudWatch Alarms
Check-Item "CloudWatch Alarms" {
    Invoke-AwsQuery @("cloudwatch", "describe-alarms", "--query", "MetricAlarms[*].AlarmName") | Where-Object { Test-Name $_ }
}

# 9. SNS Topics (print the topic name only, the full ARN contains the account ID)
Check-Item "SNS Topics" {
    Invoke-AwsQuery @("sns", "list-topics", "--query", "Topics[*].TopicArn") |
        ForEach-Object { ($_ -split ":")[-1] } | Where-Object { Test-Name $_ }
}

# 10. IAM Roles
Check-Item "IAM Roles" {
    foreach ($rName in @("fcaj-event-workshop-lambda-exec", "fcaj-project-lambda-exec", "fcaj-project-workshop-lambda-exec")) {
        try {
            Invoke-AwsQuery @("iam", "get-role", "--role-name", $rName, "--query", "Role.RoleName")
        } catch {
            # NoSuchEntity means the role is really gone; any other error is a failed check.
            if ($_.Exception.Message -notlike "*NoSuchEntity*") { throw }
        }
    }
}

Write-Host ""
Write-Host "-------------------------------------------------------" -ForegroundColor Cyan
$exitCode = 0
if ($script:leftovers -gt 0) {
    Write-Host ("CANH BAO: Con " + $script:leftovers + " tai nguyen sot lai tren AWS!") -ForegroundColor Red
    Write-Host "Vui long kiem tra cac muc [CON SOT] o tren de xu ly." -ForegroundColor Yellow
    $exitCode = 1
}
if ($script:unchecked -gt 0) {
    Write-Host ("CHUA KET LUAN DUOC: " + $script:unchecked + " muc khong kiem tra duoc.") -ForegroundColor Magenta
    Write-Host "Khong coi la da don sach. Xem loi o tren, sua roi chay lai." -ForegroundColor Yellow
    if ($exitCode -eq 0) { $exitCode = 2 }
}
if ($exitCode -eq 0) {
    Write-Host "SACH: khong con tai nguyen nao cua du an trong 10 muc da kiem tra." -ForegroundColor Green
    Write-Host "Chi phi da dung truoc do van co the hien tre tren hoa don." -ForegroundColor Green
}
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""
exit $exitCode
