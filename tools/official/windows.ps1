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

# starts a graphical program, waits and saves a picture of its window as $out\NAME.png; the caller stops the program
function Start-Shown([string]$name, [string]$exe, [string[]]$arguments, [int]$seconds) {
  Add-Type -AssemblyName System.Windows.Forms, System.Drawing
  if (-not ('Win.Api' -as [type])) { Add-Type -Namespace Win -Name Api -MemberDefinition @'
[StructLayout(LayoutKind.Sequential)] public struct Rect { public int L, T, R, B; }
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr window);
[DllImport("dwmapi.dll")] public static extern int DwmGetWindowAttribute(IntPtr window, int what, out Rect area, int size);
'@ }
  $start = @{ FilePath = $exe; PassThru = $true; WorkingDirectory = (Split-Path $exe); RedirectStandardOutput = "$PWD\$name.txt"; RedirectStandardError = "$PWD\$name.err" }
  if ($arguments) { $start.ArgumentList = $arguments }
  $p = Start-Process @start; $null = $p.Handle; $clock = [Diagnostics.Stopwatch]::StartNew(); $seen = $false
  while ($clock.Elapsed.TotalSeconds -lt $seconds -and -not $p.HasExited) { $p.Refresh(); if (-not $seen -and $p.MainWindowHandle -ne 0) { $seen = $true; Write-Host "window '$($p.MainWindowTitle)' after $([int]$clock.Elapsed.TotalMilliseconds) ms" }; Start-Sleep -Milliseconds 100 }
  $all = [Windows.Forms.SystemInformation]::VirtualScreen; $area = New-Object Drawing.Rectangle $all.X, $all.Y, $all.Width, $all.Height
  if ($p.HasExited) { Write-Host "program ended by itself after $([int]$clock.Elapsed.TotalMilliseconds) ms, exit code $($p.ExitCode), window seen: $seen" }
  else {
    $rect = New-Object Win.Api+Rect; $null = [Win.Api]::SetForegroundWindow($p.MainWindowHandle); Start-Sleep 1
    if ([Win.Api]::DwmGetWindowAttribute($p.MainWindowHandle, 9, [ref]$rect, 16) -eq 0) { $area = [Drawing.Rectangle]::FromLTRB($rect.L, $rect.T, $rect.R, $rect.B) }
  }
  foreach ($shot in @(@($name, $area), @("$name-screen", $all))) {
    $image = New-Object Drawing.Bitmap $shot[1].Width, $shot[1].Height; $g = [Drawing.Graphics]::FromImage($image)
    $g.CopyFromScreen($shot[1].Location, [Drawing.Point]::Empty, $shot[1].Size); $g.Dispose(); $image.Save("$out\$($shot[0]).png"); $image.Dispose()
  }
  $p
}

# #007 AGS Script: editor and engine of Adventure Game Studio 3.6.3.17 (Artistic License 2.0), with the project's own Sierra-style template
Invoke-Check '007' {
  Copy-Sample '007' 'room1.asc'
  Invoke-WebRequest -UseBasicParsing 'https://github.com/adventuregamestudio/ags/releases/download/v3.6.3.17/AGS-3.6.3.17.zip' -OutFile ags.zip; Expand-Archive ags.zip ags
  'package sha256: ' + (Get-FileHash ags.zip).Hash.ToLower()
  Invoke-WebRequest -UseBasicParsing 'https://github.com/adventuregamestudio/ags-template-source/archive/85723c130caeff8964a33a6ceabee6468662514a.zip' -OutFile t.zip; Expand-Archive t.zip t
  $template = (Get-ChildItem t -Directory).FullName + '\Sierra-style'
  # for the picture: a black room, without the graphics of the template
  $empty = @'

function on_event(EventType event, int data)
{
  if (event == eEventEnterRoomBeforeFadein)
  {
    DrawingSurface *surface = Room.GetDrawingSurfaceForBackground();
    surface.Clear(Game.GetColorFromRGB(0, 0, 0));
    surface.Release();
    player.Transparency = 100;
    gStatusline.Visible = false;
    mouse.Visible = false; EXTRA
  }
}
'@
  # the template with our room script, compiled by the editor itself; $built is its exit code
  function Build-Game([string]$name, [string]$text, [string]$extra) {
    Copy-Item $template $name -Recurse; Add-Content "$name\GlobalScript.asc" $empty.Replace('EXTRA', $extra); python -I "$PSScriptRoot\agsroom.py" "$PWD\$name\room1.crm"
    (Get-Item "$name\room1.crm").LastWriteTime = (Get-Date).AddHours(-2); [IO.File]::WriteAllText("$PWD\$name\room1.asc", $text)
    $p = Start-Process "$PWD\ags\AGSEditor.exe" -ArgumentList '/compile', "`"$PWD\$name\Game.agf`"" -PassThru -RedirectStandardOutput "$name.txt" -RedirectStandardError "$name.err"; $null = $p.Handle
    if (-not $p.WaitForExit(240000)) { 'the editor did not end'; Stop-Process -Id $p.Id }
    $script:built = $p.ExitCode; Get-Content "$name.txt", "$name.err" | Where-Object { $_.Trim() } | ForEach-Object { '  ' + $_.Replace("$PWD\", '') } | Select-Object -Last 25
    "$name, exit code of the editor: $built"; Get-ChildItem "$name\Compiled" -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object { '  ' + $_.FullName.Replace("$PWD\", '') + ' ' + $_.Length }
  }
  $text = [IO.File]::ReadAllText("$PWD\room1.asc")
  foreach ($try in @(@('frame', $text, ''), @('plain', $text, 'SetTextWindowGUI(-1);'))) {
    Build-Game $try[0] $try[1] $try[2]
    $exe = Get-ChildItem "$($try[0])\Compiled\Windows" -Filter *.exe -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'winsetup.exe' } | Select-Object -First 1
    if (-not $exe) { 'no game'; continue }
    $p = Start-Shown "007-$($try[0])" $exe.FullName @('--windowed', '--gfxdriver', 'software', '--log-stdout=all:info', '--script-log') 15
    if (-not $p.HasExited) { Stop-Process -Id $p.Id }; Start-Sleep 1
    Get-Content "007-$($try[0]).txt" -ErrorAction SilentlyContinue | Select-Object -Last 15
    Get-ChildItem $exe.DirectoryName, $env:APPDATA, "$env:USERPROFILE\Saved Games" -Recurse -Filter script.log -ErrorAction SilentlyContinue | ForEach-Object { "script log, $($_.Length) bytes"; Get-Content $_.FullName -Tail 6 }
  }
  Build-Game 'bad' $text.Replace('World!");', 'World!")'); if ($built -eq 0) { throw 'CONTROL ACCEPTED, it should have been refused' }; 'PASS: broken copy refused'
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

# #070 BlitzBasic: Blitz3D NG (zlib license), the maintained continuation of Blitz Research's Blitz3D
Invoke-Check '070' {
  Copy-Sample '070' 'hello.bb'
  Invoke-WebRequest -UseBasicParsing 'https://github.com/blitz3d-ng/package/releases/download/edge/blitz3d-ng-edge-windows.zip' -OutFile b.zip; Expand-Archive b.zip b
  'package sha256: ' + (Get-FileHash b.zip).Hash.ToLower()
  $env:blitzpath = "$PWD\b\blitz3d-ng"; $c = "$env:blitzpath\bin\blitzcc64.exe"; if (-not (Test-Path $c)) { $c = "$env:blitzpath\bin\blitzcc.exe" }
  Invoke-Tool "`"$c`" -v"
  $text = [IO.File]::ReadAllText("$PWD\hello.bb")
  [IO.File]::WriteAllText("$PWD\wait.bb", $text.Replace("End", "WaitKey`nEnd"))
  foreach ($name in 'hello', 'wait') {
    "=== $name.bb"; Get-Content "$name.bb"; Invoke-Tool "`"$c`" -o $name.exe $name.bb"
    if (-not (Test-Path "$name.exe")) { 'no program'; continue }
    Copy-Item "$env:blitzpath\bin\*.dll" .
    $p = Start-Shown "070-$name" "$PWD\$name.exe" @() 10; if (-not $p.HasExited) { Stop-Process -Id $p.Id }
    Get-Content "070-$name.txt", "070-$name.err" -ErrorAction SilentlyContinue | Select-Object -Last 8
    '--- run by the 32-bit compiler itself, as the command Run Program of the editor does'
    $p = Start-Shown "070-$name-32" "$env:blitzpath\bin\blitzcc.exe" @("`"$PWD\$name.bb`"") 10; if (-not $p.HasExited) { Stop-Process -Id $p.Id }
    Get-Content "070-$name-32.txt", "070-$name-32.err" -ErrorAction SilentlyContinue | Select-Object -Last 8
  }
  [IO.File]::WriteAllText("$PWD\bad.bb", $text.Replace('Print', 'Prnt')); $bad = Invoke-Tool "`"$c`" -c bad.bb"; $bad
  if ($bad -match 'exit code 0') { throw 'CONTROL ACCEPTED, it should have been refused' }; 'PASS: broken copy refused'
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
