$ErrorActionPreference = 'Stop'
$base = Join-Path $HOME 'DCLIC\DevOps'
$jdk = Join-Path $base 'tools\jdk-21'
$mvn = Join-Path $base 'tools\apache-maven-3.9.16\bin\mvn.cmd'
$java = Join-Path $jdk 'bin\java.exe'
if (!(Test-Path -LiteralPath $mvn -PathType Leaf) -or !(Test-Path -LiteralPath $java -PathType Leaf)) { throw 'HOLD_TOOL_PATHS' }
$oldJava = $env:JAVA_HOME
$oldPath = $env:Path
Push-Location -LiteralPath $PSScriptRoot
try {
    $env:JAVA_HOME = $jdk
    $env:Path = (Join-Path $jdk 'bin') + ';' + $oldPath
    & $mvn --version
    if ($LASTEXITCODE -ne 0) { throw 'HOLD_MAVEN_VERSION' }
    & $mvn -B -ntp clean verify
    if ($LASTEXITCODE -ne 0) { throw 'HOLD_MAVEN_BUILD' }
    $reports = @(Get-ChildItem -Path 'target\surefire-reports' -Filter 'TEST-*.xml' -File)
    if ($reports.Count -eq 0) { throw 'HOLD_NO_REPORTS' }
    $tests=0; $failures=0; $errors=0; $skipped=0
    foreach ($r in $reports) {
        [xml]$x = Get-Content -LiteralPath $r.FullName -Raw
        $tests += [int]$x.testsuite.tests
        $failures += [int]$x.testsuite.failures
        $errors += [int]$x.testsuite.errors
        $skipped += [int]$x.testsuite.skipped
    }
    Write-Host "TESTS=$tests FAILURES=$failures ERRORS=$errors SKIPPED=$skipped"
    if ($tests -ne 6 -or $failures -ne 0 -or $errors -ne 0 -or $skipped -ne 0) { throw 'HOLD_TEST_RESULTS' }
    $jar = Join-Path $PSScriptRoot 'target\dclic-java-ci-1.0.0-SNAPSHOT.jar'
    if (!(Test-Path -LiteralPath $jar -PathType Leaf)) { throw 'HOLD_JAR_MISSING' }
    $output = & $java -jar $jar
    if ($LASTEXITCODE -ne 0 -or ($output -join "`n") -ne 'DCLIC CI: 7 + 5 = 12') { throw 'HOLD_JAR_EXECUTION' }
    Write-Host $output
    Write-Host ('JAR_SHA256=' + (Get-FileHash -LiteralPath $jar -Algorithm SHA256).Hash.ToLowerInvariant())
    Write-Host 'PASS_S2_06_LOCAL_BUILD'
} finally {
    $env:JAVA_HOME = $oldJava
    $env:Path = $oldPath
    Pop-Location
}
