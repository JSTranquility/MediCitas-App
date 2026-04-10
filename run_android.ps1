param(
  [string]$EmulatorId = 'flutter_emulator',
  [string]$DeviceId,
  [switch]$NoResident
)

$ErrorActionPreference = 'Stop'

function Get-FreeDriveLetter {
  foreach ($letter in 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z') {
    if (-not (Test-Path "${letter}:\")) {
      return "${letter}:"
    }
  }

  throw 'No hay una letra de unidad disponible para crear el alias temporal.'
}

function Get-RunningAndroidDeviceId {
  $devicesOutput = flutter devices
  $match = [regex]::Match($devicesOutput, '(emulator-\d+)')

  if ($match.Success) {
    return $match.Groups[1].Value
  }

  return $null
}

$projectDir = (Resolve-Path $PSScriptRoot).Path
$drive = Get-FreeDriveLetter
$locationPushed = $false

subst $drive $projectDir | Out-Null

try {
  $resolvedDeviceId = $DeviceId

  if (-not $resolvedDeviceId) {
    $resolvedDeviceId = Get-RunningAndroidDeviceId
  }

  if (-not $resolvedDeviceId) {
    flutter emulators --launch $EmulatorId | Out-Null

    for ($attempt = 0; $attempt -lt 24; $attempt++) {
      Start-Sleep -Seconds 5
      $resolvedDeviceId = Get-RunningAndroidDeviceId

      if ($resolvedDeviceId) {
        break
      }
    }
  }

  if (-not $resolvedDeviceId) {
    throw 'No se encontró un emulador Android activo. Inicia uno manualmente o pasa -DeviceId.'
  }

  Push-Location "$drive\"
  $locationPushed = $true

  $flutterArgs = @('run', '-d', $resolvedDeviceId, '--debug')
  if ($NoResident) {
    $flutterArgs += '--no-resident'
  }

  & flutter @flutterArgs
  exit $LASTEXITCODE
}
finally {
  if ($locationPushed) {
    Pop-Location
  }

  subst $drive /d | Out-Null
}
