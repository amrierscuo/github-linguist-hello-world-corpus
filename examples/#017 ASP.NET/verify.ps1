param([Parameter(Mandatory = $true)][string]$BuildDirectory)
$ErrorActionPreference = 'Stop'
$buildRoot = [IO.Path]::GetFullPath($BuildDirectory)
$frameworkRoot = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'
$compiler = Join-Path $frameworkRoot 'csc.exe'
$aspnetCompiler = Join-Path $frameworkRoot 'aspnet_compiler.exe'
if (!(Test-Path -LiteralPath $compiler) -or !(Test-Path -LiteralPath $aspnetCompiler)) {
    throw '.NET Framework 4.x for Windows is required; ASP.NET Core does not compile Web Forms.'
}
if (Test-Path -LiteralPath $buildRoot) {
    throw 'Use a new build folder: the check does not overwrite existing folders.'
}
$siteRoot = Join-Path $buildRoot 'site'
$binRoot = Join-Path $siteRoot 'bin'
New-Item -ItemType Directory -Path $binRoot -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'hello.aspx') -Destination $siteRoot
$hostExecutable = Join-Path $binRoot 'VerifyHost.exe'
& $compiler /nologo /target:exe /r:System.Web.dll ('/out:' + $hostExecutable) (Join-Path $PSScriptRoot 'VerifyHost.cs')
if ($LASTEXITCODE -ne 0) { throw 'Compilation of VerifyHost.cs failed.' }
& $aspnetCompiler -v / -p $siteRoot (Join-Path $buildRoot 'precompiled')
if ($LASTEXITCODE -ne 0) { throw 'ASP.NET compilation failed.' }
& $hostExecutable ($siteRoot + [IO.Path]::DirectorySeparatorChar)
if ($LASTEXITCODE -ne 0) { throw 'ASP.NET execution failed.' }
