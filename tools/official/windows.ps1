# windows.ps1: runs unchanged main samples with Microsoft's own tools for their format. It always ends with 0.
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
$out = "$env:RUNNER_TEMP\official"; New-Item -ItemType Directory -Force $out | Out-Null
$vs = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products '*' -property installationPath
function Copy-Sample([string]$id, [string]$file) {
  $dir = (Get-ChildItem 'examples' -Directory | Where-Object { $_.Name.StartsWith("#$id ") }).FullName
  $work = "$env:RUNNER_TEMP\w$id"; New-Item -ItemType Directory -Force $work | Out-Null
  Copy-Item -LiteralPath "$dir\$file" "$work\$file"; Set-Location $work
  'sample sha256: ' + (Get-FileHash $file).Hash.ToLower() + "  $file"
}
# native tools run from a command file, so their messages do not count as PowerShell errors
function Invoke-Tool([string[]]$lines) {
  @('@echo off', "call `"$vs\VC\Auxiliary\Build\vcvars64.bat`" >nul") + ($lines | ForEach-Object { "$_ || exit /b 1" }) | Out-File run.cmd -Encoding ascii
  cmd /c '.\run.cmd 2>&1'; "exit code $LASTEXITCODE"
}
function Invoke-Check([string]$id, [scriptblock]$body) {
  "::group::$id"; $code = 0; $back = Get-Location
  try { & $body *>&1 | Tee-Object "$out\$id.log" } catch { "FAILED: $_"; "FAILED: $_" | Out-File -Append "$out\$id.log"; $code = 1 }
  Set-Location $back; "$code" | Out-File "$out\$id.code" -Encoding ascii; '::endgroup::'; "$id ended with $code"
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
