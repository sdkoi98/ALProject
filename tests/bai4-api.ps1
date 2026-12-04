[CmdletBinding(DefaultParameterSetName = 'Full')]
param(
    [Parameter(Mandatory)]
    [guid]$TenantId,

    [guid]$CompanyId = [guid]::Empty,

    [Parameter(Mandatory, ParameterSetName = 'Full')]
    [ValidateLength(1, 20)]
    [string]$CustomerNumber,

    [Parameter(Mandatory, ParameterSetName = 'Probe')]
    [switch]$ProbeOnly
)

$ErrorActionPreference = 'Stop'
$environmentUrl = "https://api.businesscentral.dynamics.com/v2.0/$TenantId/Sandbox_YSKH_DEV"
$secureToken = Read-Host 'Enter the Business Central OAuth access token' -AsSecureString
$accessToken = [System.Net.NetworkCredential]::new('', $secureToken).Password.Trim() -replace '^Bearer\s+', ''
if ([string]::IsNullOrWhiteSpace($accessToken)) {
    throw 'An OAuth access token is required.'
}

if ($CompanyId -eq [guid]::Empty) {
    $companyFilter = [uri]::EscapeDataString("name eq 'TEST'")
    $companyUrl = $environmentUrl + '/api/v2.0/companies?$filter=' + $companyFilter
    $companyResponse = Invoke-RestMethod -UseBasicParsing -DisableKeepAlive -Uri $companyUrl -Headers @{
        Authorization = "Bearer $accessToken"
        Accept = 'application/json'
    }
    $testCompanies = @($companyResponse.value | Where-Object { $_.name -eq 'TEST' })
    if ($testCompanies.Count -ne 1 -or -not $testCompanies[0].id) {
        throw 'Company TEST was not found. Pass its ID explicitly with -CompanyId.'
    }
    $CompanyId = [guid]$testCompanies[0].id
    Write-Host 'GET companies passed. Found company TEST.'
}
$apiUrl = "$environmentUrl/api/yskh/training/v1.0/companies($CompanyId)"

function Invoke-TrainingApi {
    param(
        [string]$Method,
        [string]$Path,
        [hashtable]$Body,
        [string]$ETag
    )

    $headers = @{ Authorization = "Bearer $accessToken"; Accept = 'application/json' }
    if ($ETag) {
        $headers['If-Match'] = $ETag
    }

    $request = @{
        Uri = "$apiUrl/$Path"
        Method = $Method
        Headers = $headers
        UseBasicParsing = $true
        DisableKeepAlive = $true
    }
    if ($null -ne $Body) {
        $request.ContentType = 'application/json'
        $request.Body = ConvertTo-Json -InputObject $Body -Compress
    }

    Write-Host "Calling $Method /$Path"
    try {
        Invoke-RestMethod @request
    }
    catch {
        $response = $_.Exception.Response
        if ($response -and ([int]$response.StatusCode -in 401, 403)) {
            Write-Warning "Business Central denied $Method /$Path (HTTP $([int]$response.StatusCode)). Check that the signed-in user has the YSKH TRAINING API permission set in the selected company and that the extension is installed in Sandbox_YSKH_DEV."
        }
        if ($_.Exception -is [System.Net.WebException] -and
            $_.Exception.Status -eq [System.Net.WebExceptionStatus]::ServerProtocolViolation) {
            Write-Warning "Windows PowerShell could not read the HTTP response for $Method /$Path. For a write request, check the sandbox for the test record before sending the request again."
        }
        throw
    }
}

Invoke-TrainingApi GET 'items?$top=5' | Out-Null
Write-Host 'GET items passed.'
if ($ProbeOnly) {
    return
}

$suffix = [guid]::NewGuid().ToString('N').Substring(0, 12).ToUpperInvariant()
$orderNumber = "BT4-$suffix"
Write-Host "Test order: $orderNumber. Test items end in $suffix."

$disposableItem = Invoke-TrainingApi POST 'items' @{
    name = "BT4 temporary $suffix"
    unitPrice = 40
    vatPercent = 6
}
if (-not $disposableItem.id -or -not $disposableItem.number) {
    throw 'POST items did not return an ID and an automatically assigned item number.'
}
$itemPath = "items($($disposableItem.id))"

Invoke-TrainingApi PATCH $itemPath @{ name = "BT4 updated $suffix"; unitPrice = 45; quantity = 1000 } $disposableItem.'@odata.etag' | Out-Null
$updatedItem = Invoke-TrainingApi GET $itemPath
if ($updatedItem.name -ne "BT4 updated $suffix" -or [decimal]$updatedItem.unitPrice -ne 45 -or [decimal]$updatedItem.quantity -ne 1000) {
    throw 'PATCH items did not save the expected name, price and quantity.'
}
Invoke-TrainingApi DELETE $itemPath -ETag $updatedItem.'@odata.etag' | Out-Null
try {
    Invoke-TrainingApi GET $itemPath | Out-Null
    throw 'The temporary item still exists after DELETE.'
}
catch {
    if (-not $_.Exception.Response -or [int]$_.Exception.Response.StatusCode -ne 404) {
        throw
    }
}
Write-Host 'POST, PATCH and DELETE item passed.'

$orderItem = Invoke-TrainingApi POST 'items' @{
    name = "BT4 order item $suffix"
    unitPrice = 40
    vatPercent = 6
}
$order = Invoke-TrainingApi POST 'salesOrders' @{
    number = $orderNumber
    customerNumber = $CustomerNumber
}
if (-not $order.id -or $order.number -ne $orderNumber) {
    throw 'POST salesOrders did not return the expected order.'
}
Write-Host "Created $orderNumber using item $($orderItem.number)."

Invoke-TrainingApi POST 'salesOrderLines' @{
    orderNumber = $orderNumber
    lineNumber = 10000
    itemNumber = $orderItem.number
    quantity = 2
} | Out-Null

Invoke-TrainingApi GET 'salesOrders?$top=5' | Out-Null
$numberFilter = [uri]::EscapeDataString("number eq '$orderNumber'")
$result = Invoke-TrainingApi GET ('salesOrders?$filter=' + $numberFilter + '&$expand=salesOrderLines')
$orders = @($result.value)
if ($orders.Count -ne 1 -or $orders[0].number -ne $orderNumber) {
    throw 'The order-number filter did not return exactly the order just created.'
}

$lines = @($orders[0].salesOrderLines)
if ($lines.Count -ne 1 -or $lines[0].itemNumber -ne $orderItem.number -or
    [decimal]$lines[0].quantity -ne 2 -or [decimal]$lines[0].amountIncludingVat -ne 84.8 -or
    [decimal]$orders[0].amountIncludingVat -ne 84.8) {
    throw 'The order details or totals did not match the test data.'
}

Write-Host 'POST order and line, GET salesOrders and GET order details passed.'
Write-Host "Sandbox test data retained: order $orderNumber and item $($orderItem.number)."
