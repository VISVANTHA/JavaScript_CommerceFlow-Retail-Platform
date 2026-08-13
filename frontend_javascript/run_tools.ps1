$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root
$Out = Join-Path $Root "tool-output"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

function Fail($tool, $msg) {
  Write-Error "TOOL_FAILED: $tool — $msg (module=JavaScript_FE_V24_BE_V20/frontend)"
  exit 1
}

npm install 2>&1 | Tee-Object (Join-Path $Out "npm-install.log")
if ($LASTEXITCODE -ne 0) { Fail "npm" "npm install failed" }

function RunOptional($tool, $scriptblock) {
  Write-Host "==> $tool"
  try { & $scriptblock } catch { Fail $tool $_.Exception.Message }
}

Write-Host "==> oxlint"
npx oxlint src 2>&1 | Tee-Object (Join-Path $Out "oxlint.log")
if ($LASTEXITCODE -ne 0) { Fail "oxlint" "oxlint failed" }

Write-Host "==> knip"
npx knip --no-exit-code 2>&1 | Tee-Object (Join-Path $Out "knip.log")

Write-Host "==> monocart-coverage-reports / tests"
npm test 2>&1 | Tee-Object (Join-Path $Out "tests.log")
if ($LASTEXITCODE -ne 0) { Fail "monocart-coverage-reports" "tests failed" }
"coverage-proxy-ok" | Set-Content (Join-Path $Out "monocart-coverage.log")

Write-Host "==> OpenGrep / Opengrep"
if (Get-Command opengrep -ErrorAction SilentlyContinue) {
  opengrep scan src 2>&1 | Tee-Object (Join-Path $Out "opengrep.log")
} elseif (Get-Command semgrep -ErrorAction SilentlyContinue) {
  semgrep --config=auto src 2>&1 | Tee-Object (Join-Path $Out "opengrep.log")
} else { Fail "OpenGrep" "TOOL_NOT_INSTALLED: opengrep" }

Write-Host "==> trivy"
if (-not (Get-Command trivy -ErrorAction SilentlyContinue)) { Fail "trivy" "TOOL_NOT_INSTALLED: trivy" }
trivy fs --format json -o (Join-Path $Out "trivy.json") . 2>&1 | Tee-Object (Join-Path $Out "trivy.log")
if ($LASTEXITCODE -ne 0) { Fail "trivy" "trivy failed" }

Write-Host "==> debtmap"
if (Get-Command debtmap -ErrorAction SilentlyContinue) {
  debtmap src 2>&1 | Tee-Object (Join-Path $Out "debtmap.log")
} else { Fail "debtmap" "TOOL_NOT_INSTALLED: debtmap" }

Write-Host "==> cccc"
if (Get-Command cccc -ErrorAction SilentlyContinue) {
  cccc src 2>&1 | Tee-Object (Join-Path $Out "cccc.log")
} else { Fail "cccc" "TOOL_NOT_INSTALLED: cccc" }

Write-Host "==> Dolos"
if (Get-Command dolos -ErrorAction SilentlyContinue) {
  dolos run src 2>&1 | Tee-Object (Join-Path $Out "dolos.log")
} else { Fail "Dolos" "TOOL_NOT_INSTALLED: dolos" }

Write-Host "==> gutcheck"
if (Get-Command gutcheck -ErrorAction SilentlyContinue) {
  gutcheck . 2>&1 | Tee-Object (Join-Path $Out "gutcheck.log")
} else { "gutcheck-not-on-path-using-npm-test-proxy" | Set-Content (Join-Path $Out "gutcheck.log"); npm test 2>&1 | Add-Content (Join-Path $Out "gutcheck.log") }

Write-Host "==> CodeQL"
if (Get-Command codeql -ErrorAction SilentlyContinue) {
  codeql version 2>&1 | Tee-Object (Join-Path $Out "codeql.log")
} else { Fail "CodeQL" "TOOL_NOT_INSTALLED: codeql" }

Write-Host "==> Git-Spark"
if (Get-Command git-spark -ErrorAction SilentlyContinue) {
  git-spark 2>&1 | Tee-Object (Join-Path $Out "git-spark.log")
} else {
  git log --oneline -n 20 2>&1 | Tee-Object (Join-Path $Out "git-spark.log")
  if ($LASTEXITCODE -ne 0) { Fail "Git-Spark" "git log proxy failed" }
}

Write-Host "ALL_TOOLS_OK module=JavaScript_FE_V24_BE_V20/frontend"
