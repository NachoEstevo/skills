#Requires -Version 7.3

[CmdletBinding(DefaultParameterSetName = 'Text')]
param(
    [Parameter(Position = 0)]
    [ValidateSet('neon', 'neon-xhigh', 'hydrogen', 'orchestrator-neon', 'carbon', 'argon', 'opus', 'fable', 'sonnet')]
    [string] $Model = 'neon',

    [Parameter(Mandatory, Position = 1, ParameterSetName = 'Text')]
    [string] $Prompt,

    [Parameter(Mandatory, ParameterSetName = 'File')]
    [string] $PromptFile
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandArgumentPassing = 'Standard'
$PSNativeCommandUseErrorActionPreference = $false
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

if ($PSCmdlet.ParameterSetName -eq 'File') {
    $Prompt = Get-Content -LiteralPath $PromptFile -Raw -Encoding utf8
}
if ([string]::IsNullOrWhiteSpace($Prompt)) {
    throw 'El prompt debe contener texto.'
}

$googleModels = @{
    neon                = 'gemini-4-neon-high'
    'neon-xhigh'        = 'gemini-4-neon-xhigh'
    hydrogen            = 'gemini-4-hydrogen-medium'
    'orchestrator-neon' = 'gemini-pro-orchestrator-neon'
    carbon              = 'gemini-4-carbon-high'
    argon               = 'gemini-4-argon-high'
}

Push-Location -LiteralPath $PSScriptRoot
try {
    if ($googleModels.ContainsKey($Model)) {
        $agy = Join-Path $env:LOCALAPPDATA 'agy\bin\agy.exe'
        $modelId = $googleModels[$Model]
        $message = @{
            event   = 'user'
            message = @{ content = $Prompt }
        } | ConvertTo-Json -Depth 3 -Compress

        $events = $message | & $agy --model $modelId --mode plan --sandbox --input-format stream-json --output-format stream-json --print-timeout 5m
        $exitCode = $LASTEXITCODE
        $parsedEvents = $events | ConvertFrom-Json
        $result = $parsedEvents | Where-Object event -eq 'result' | Select-Object -Last 1 -ExpandProperty result
        if ($exitCode -ne 0 -or $result.status -ne 'SUCCESS') {
            throw "Antigravity ($modelId, exit $exitCode): $($result.error)"
        }

        $session = $parsedEvents | Where-Object event -eq 'init' | Select-Object -First 1 -ExpandProperty init
        [pscustomobject]@{ Model = $session.model ?? $modelId; Response = $result.response.TrimEnd() }
        return
    }

    $modelId = if ($Model -eq 'opus') { 'claude-opus-5-5' } else { $Model }
    $savedApiKey = $env:ANTHROPIC_API_KEY
    try {
        $env:ANTHROPIC_API_KEY = $null
        $auth = claude auth status | ConvertFrom-Json
        if ($LASTEXITCODE -ne 0 -or $auth.authMethod -ne 'claude.ai' -or -not $auth.subscriptionType) {
            throw 'Claude Code requiere una sesión con suscripción. Ejecutá claude auth login y elegí tu cuenta de Claude.'
        }
        $output = $Prompt | claude -p --model $modelId --output-format json --tools '' --strict-mcp-config --no-session-persistence --disable-slash-commands --settings '{"disableAllHooks":true}'
        $exitCode = $LASTEXITCODE
    } finally {
        $env:ANTHROPIC_API_KEY = $savedApiKey
    }

    $result = $output | ConvertFrom-Json
    if ($exitCode -ne 0 -or $null -eq $result -or $result.is_error) {
        throw "Claude Code ($modelId, exit $exitCode): $($result.result)"
    }
    $usedModels = $result.modelUsage.PSObject.Properties.Name
    [pscustomobject]@{ Model = $usedModels -join ', '; Response = $result.result }
} finally {
    Pop-Location
}
