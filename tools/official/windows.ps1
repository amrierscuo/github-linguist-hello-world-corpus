# windows.ps1 [NNN ...]: runs unchanged main samples on Windows with the original program of their language or format, all of them without numbers.
# It always ends with 0.
param([string[]]$only)
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
$out = "$env:RUNNER_TEMP\official"; New-Item -ItemType Directory -Force $out | Out-Null
function Copy-Sample([string]$id, [string[]]$files) {
  $dir = (Get-ChildItem 'examples' -Directory | Where-Object { $_.Name.StartsWith("#$id ") }).FullName
  $work = "$env:RUNNER_TEMP\w$id"; New-Item -ItemType Directory -Force $work | Out-Null
  foreach ($file in $files) { Copy-Item -LiteralPath "$dir\$file" "$work\$file" }; Set-Location $work
  foreach ($file in $files) { 'sample sha256: ' + (Get-FileHash $file).Hash.ToLower() + "  $file" }
}
# native tools run from a command file, so their messages do not count as PowerShell errors
function Invoke-Tool([string[]]$lines) {
  $vs = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products '*' -property installationPath
  @('@echo off', "call `"$vs\VC\Auxiliary\Build\vcvars64.bat`" >nul") + ($lines | ForEach-Object { "$_ || exit /b 1" }) | Out-File run.cmd -Encoding ascii
  cmd /c '.\run.cmd 2>&1'; "exit code $LASTEXITCODE"
}
# verify.ps1 of a sample in a new PowerShell, as its README says; $verifyExit is its exit code
function Invoke-Verify([string]$folder, [string[]]$arguments) {
  $ErrorActionPreference = 'Continue'
  & "$PSHOME\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "$folder\verify.ps1" @arguments 2>&1 | ForEach-Object { "$_" }
  $script:verifyExit = $LASTEXITCODE
}
# a control: verify.ps1 must fail with exactly this message
function Test-Refusal([string]$what, [string]$folder, [string[]]$arguments, [string]$message) {
  $lines = @(Invoke-Verify $folder $arguments)
  if ($verifyExit -eq 0 -or $lines -cnotcontains $message) { $lines; throw "CONTROL, ${what}: the message '$message' did not come" }
  $lines | Where-Object { $_ -match 'error|^FAIL|^Hello' -and $_ -notmatch '^\s*\+' } | ForEach-Object { '  ' + ($_.Trim() -replace [regex]::Escape("$PWD\"), '') } | Select-Object -First 3
  "PASS: $what, refused: $message"
}
# a copy of the working folder with one text replaced
function New-Copy([string]$name, [string]$file, [string]$old, [string]$new) {
  New-Item -ItemType Directory $name | Out-Null; Get-ChildItem -File | Copy-Item -Destination $name
  $text = [IO.File]::ReadAllText("$PWD\$file"); if (-not $text.Contains($old)) { throw "nothing to replace in $file" }
  [IO.File]::WriteAllText("$PWD\$name\$file", $text.Replace($old, $new)); "$PWD\$name"
}
function Invoke-Check([string]$id, [scriptblock]$body) {
  if ($only -and $only -notcontains $id) { return }
  "::group::$id"; $code = 0; $back = Get-Location
  try { & $body *>&1 | Tee-Object "$out\$id.log" } catch { "FAILED: $_"; "FAILED: $_" | Out-File -Append "$out\$id.log"; $code = 1 }
  Set-Location $back; "$code" | Out-File "$out\$id.code" -Encoding ascii; '::endgroup::'; "$id ended with $code"
}

# #015 ASL: iasl and acpiexec 20250807 for Windows, from ACPICA, the reference implementation of ACPI by Intel (its license, or BSD, or GPL-2.0)
Invoke-Check '015' {
  Copy-Sample '015' 'hello.asl', 'verify.ps1'
  $u = 'https://github.com/open-acpica/acpica/releases/download/20250807/iasl-win-20250807.zip'
  Invoke-WebRequest -UseBasicParsing $u -OutFile "$env:RUNNER_TEMP\acpica.zip"; Expand-Archive "$env:RUNNER_TEMP\acpica.zip" "$env:RUNNER_TEMP\acpica"
  'package sha256: ' + (Get-FileHash "$env:RUNNER_TEMP\acpica.zip").Hash.ToLower()
  $tool = Split-Path (Get-ChildItem "$env:RUNNER_TEMP\acpica" -Recurse -Filter acpiexec.exe | Select-Object -First 1).FullName
  '----'; Invoke-Verify "$PWD" '-AcpicaDirectory', $tool, '-BuildDirectory', "$PWD\build"; '----'
  if ($verifyExit -ne 0) { throw 'unexpected output' }
  Test-Refusal 'no ACPICA tools' "$PWD" ('-AcpicaDirectory', "$PWD\none", '-BuildDirectory', "$PWD\b1") 'iasl.exe and acpiexec.exe from the ACPICA toolchain are required.'
  Test-Refusal 'folder that exists' "$PWD" ('-AcpicaDirectory', $tool, '-BuildDirectory', "$PWD\build") 'Use a new build folder: the check does not overwrite existing folders.'
  Test-Refusal 'copy without a closing quote' (New-Copy 'c1' 'hello.asl' '("Hello World")' '("Hello World)') ('-AcpicaDirectory', $tool, '-BuildDirectory', "$PWD\b2") 'ASL compilation failed.'
  Test-Refusal 'copy with another greeting' (New-Copy 'c2' 'hello.asl' 'Hello World' 'Hello Moon') ('-AcpicaDirectory', $tool, '-BuildDirectory', "$PWD\b3") 'The HWLD method did not give the expected result.'
  # one Sleep waits two seconds at most, so twenty of them pass the limit of 30 seconds
  Test-Refusal 'copy that sleeps 40 seconds' (New-Copy 'c3' 'hello.asl' 'Store (' (('Sleep (2000) ' * 20) + 'Store (')) ('-AcpicaDirectory', $tool, '-BuildDirectory', "$PWD\b4") 'acpiexec did not finish within 30 seconds.'
}

# #017 ASP.NET: aspnet_compiler and the ASP.NET runtime of the .NET Framework 4.8 in Windows, by Microsoft (part of Windows)
Invoke-Check '017' {
  Copy-Sample '017' 'hello.aspx', 'VerifyHost.cs', 'verify.ps1'
  '----'; Invoke-Verify "$PWD" '-BuildDirectory', "$PWD\build"; '----'
  if ($verifyExit -ne 0) { throw 'unexpected output' }
  $windir = $env:WINDIR; $env:WINDIR = "$PWD\none"
  try { Test-Refusal 'no .NET Framework' "$PWD" ('-BuildDirectory', "$PWD\b1") '.NET Framework 4.x for Windows is required; ASP.NET Core does not compile Web Forms.' } finally { $env:WINDIR = $windir }
  Test-Refusal 'folder that exists' "$PWD" ('-BuildDirectory', "$PWD\build") 'Use a new build folder: the check does not overwrite existing folders.'
  Test-Refusal 'VerifyHost.cs without a semicolon' (New-Copy 'c1' 'VerifyHost.cs' 'return 0;' 'return 0') ('-BuildDirectory', "$PWD\b2") 'Compilation of VerifyHost.cs failed.'
  Test-Refusal 'page without a closing quote' (New-Copy 'c2' 'hello.aspx' '"Hello World" %>' '"Hello World %>') ('-BuildDirectory', "$PWD\b3") 'ASP.NET compilation failed.'
  Test-Refusal 'page with another greeting' (New-Copy 'c3' 'hello.aspx' 'Hello World' 'Hello Moon') ('-BuildDirectory', "$PWD\b4") 'ASP.NET execution failed.'
}

# #167 DirectX 3D File: D3DX9 from Microsoft's NuGet package Microsoft.DXSDK.D3DX (DirectX SDK license), which defined and loads the .x format
Invoke-Check '167' {
  Copy-Item "$PSScriptRoot\xinfo.cpp" "$env:RUNNER_TEMP\xinfo.cpp"
  Copy-Sample '167' 'hello.x'
  $u = 'https://api.nuget.org/v3-flatcontainer/microsoft.dxsdk.d3dx/9.29.952.8/microsoft.dxsdk.d3dx.9.29.952.8.nupkg'
  Invoke-WebRequest -UseBasicParsing $u -OutFile d3dx.zip; Expand-Archive d3dx.zip d3dx
  'package sha256: ' + (Get-FileHash d3dx.zip).Hash.ToLower()
  Copy-Item d3dx\build\native\release\bin\x64\D3DX9_43.dll .
  $v = (Get-Item D3DX9_43.dll).VersionInfo; "$($v.OriginalFilename) $($v.ProductVersion) ($($v.CompanyName))"
  Invoke-Tool 'cl /nologo /EHsc /I d3dx\build\native\include ..\xinfo.cpp /link /LIBPATH:d3dx\build\native\release\lib\x64 d3dx9.lib d3d9.lib user32.lib'
  $text = Invoke-Tool 'xinfo hello.x'; $text
  if (-not ($text -match 'frame HelloWorld') -or -not ($text -match 'mesh GreetingTriangle: 3 vertices, 1 faces')) { throw 'unexpected output' }
  'PASS: Microsoft D3DX9 loaded the frame HelloWorld and its triangle'
  (Get-Content hello.x -Raw).Replace('Mesh GreetingTriangle {', 'Mesh GreetingTriangle') | Out-File bad.x -Encoding ascii
  $bad = Invoke-Tool 'xinfo bad.x'; $bad
  if ($bad -match 'exit code 0') { throw 'CONTROL ACCEPTED, it should have been refused' }; 'PASS: broken copy refused'
}

# #616 Rich Text Format: the Rich Edit control of Windows, by Microsoft, the author of the format
Invoke-Check '616' {
  Copy-Sample '616' 'hello.rtf'
  Add-Type -AssemblyName System.Windows.Forms
  $r = New-Object System.Windows.Forms.RichTextBox; $r.LoadFile("$PWD\hello.rtf")
  [Diagnostics.Process]::GetCurrentProcess().Modules | Where-Object { $_.ModuleName -match 'riched|msftedit' } | ForEach-Object { "$($_.ModuleName) $($_.FileVersionInfo.FileVersion) ($($_.FileVersionInfo.CompanyName))" }
  "text: $($r.Text.TrimEnd())"; "font: $($r.SelectionFont.Name)"
  if ($r.Text.TrimEnd() -cne 'Hello, World!') { throw 'unexpected text' }; 'PASS: the text is the greeting'
  # Rich Edit forgives most damage; a first group closed too early leaves no text to read
  (Get-Content hello.rtf -Raw).Replace('{\rtf1', '{\rtf1}') | Out-File bad.rtf -Encoding ascii
  $r.Clear(); $r.LoadFile("$PWD\bad.rtf"); "text of the broken copy: [$($r.Text)]"
  if ($r.Text -match 'Hello, World!') { throw 'CONTROL ACCEPTED, it should not give the greeting' }; 'PASS: the Rich Edit control reads no greeting from the broken copy'
}

# #772 Win32 Message File: Microsoft's Message Compiler (mc.exe) and Resource Compiler from the Windows SDK, then FormatMessageW
Invoke-Check '772' {
  $verify = (Get-ChildItem 'examples' -Directory | Where-Object { $_.Name.StartsWith('#772 ') }).FullName + '\verify.ps1'
  Copy-Sample '772' 'hello.mc'
  Invoke-Tool @('for %%i in (mc.exe) do @echo %%~$PATH:i', 'mc -h . -r . hello.mc', 'rc /nologo /fo hello.res hello.rc', 'link /nologo /DLL /NOENTRY /MACHINE:X64 /OUT:messages.dll hello.res')
  & $verify -LibraryPath "$PWD\messages.dll"
  (Get-Content hello.mc -Raw).Replace('MessageId=1', 'MessageId=one') | Out-File bad.mc -Encoding ascii
  $bad = Invoke-Tool 'mc -h . -r . bad.mc'; $bad
  if ($bad -match 'exit code 0') { throw 'CONTROL ACCEPTED, it should have been refused' }; 'PASS: broken copy refused'
}
exit 0
