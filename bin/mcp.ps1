# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/mcp.ps1
# Version: 3.2
# Date: 2025-08-18
# ============================================================
[CmdletBinding()]
param(
  [ValidateSet('aws','azure','gcp','oci')] [string]$Provider,
  [ValidateSet('dev','stage','prod')] [string]$Env,
  [string]$Stack,
  [switch]$UseTerragrunt, [switch]$Bootstrap, [switch]$Wizard, [switch]$Yes, [switch]$NoPreflight
)
function Require-Command($Name) { if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) { throw "Missing required command: $Name" } }
function Test-AwsAuth(){ aws sts get-caller-identity | Out-Null; return ($LASTEXITCODE -eq 0) }
function Test-AzureAuth(){ az account show | Out-Null; return ($LASTEXITCODE -eq 0) }
function Test-GcpAuth(){ gcloud config get-value account --quiet | Out-Null; return ($LASTEXITCODE -eq 0) }
function Test-OciAuth(){ if (Test-Path "~/.oci/config") { oci iam region list | Out-Null; return ($LASTEXITCODE -eq 0) } else { return $false } }
function Select-FromList([string]$Title, [string[]]$Options) { Write-Host "== $Title =="; for ($i=0;$i -lt $Options.Length;$i++){Write-Host ("[{0}] {1}" -f ($i+1), $Options[$i])}; do{ $i=Read-Host "Choose 1..$($Options.Length)" } until ([int]::TryParse($i,[ref]0) -and [int]$i -ge 1 -and [int]$i -le $Options.Length); return $Options[[int]$i-1] }
function Preflight($provider) { if ($NoPreflight) { return }; Require-Command terraform; $ok=$true; switch ($provider) { 'aws'{Require-Command aws;$ok=Test-AwsAuth()} 'azure'{Require-Command az;$ok=Test-AzureAuth()} 'gcp'{Require-Command gcloud;$ok=Test-GcpAuth()} 'oci'{Require-Command oci;$ok=Test-OciAuth()} default{$ok=$false} }; if (-not $ok) { if ($Yes) { Write-Warning "Pre-flight failed; continuing due to -Yes." } else { $yn=Read-Host "Pre-flight failed. Continue anyway? (y/n)"; if ($yn -notmatch '^[Yy]') { throw "Pre-flight failed." } } } }
function Invoke-Bootstrap($provider) { if (-not $Bootstrap) { return }; switch ($provider) { 'aws'{ Push-Location 'bootstrap/aws/state'; terraform init -input=false; terraform apply -auto-approve; Pop-Location } 'azure'{ Push-Location 'bootstrap/azure/state'; terraform init -input=false; terraform apply -auto-approve; Pop-Location } 'gcp'{ Push-Location 'bootstrap/gcp/state'; terraform init -input=false; terraform apply -auto-approve; Pop-Location } 'oci'{ Push-Location 'bootstrap/oci/state'; terraform init -input=false; terraform apply -auto-approve; Pop-Location } } }
function Run-TGorTF($provider,$env,$stack) { $tgDir="terragrunt/live/$provider/$env/$stack"; if ($UseTerragrunt -and (Get-Command terragrunt -ErrorAction SilentlyContinue) -and (Test-Path $tgDir)) { Push-Location $tgDir; terragrunt init; terragrunt apply -auto-approve; Pop-Location } else { $tfDir="providers/$provider/$stack"; if (-not (Test-Path $tfDir)) { throw "Terraform root not found: $tfDir" }; Push-Location $tfDir; terraform init -input=false; terraform plan -input=false -out tfplan; terraform apply -auto-approve tfplan; Pop-Location } }
if ($Wizard) { & ./bin/wizard.ps1; exit $LASTEXITCODE }
if ($Provider -and $Env -and $Stack) { Preflight -provider $Provider } else { if ($Yes) { throw "When using -Yes, you must also set -Provider, -Env, and -Stack." }; if (-not $Provider) { $Provider=Select-FromList -Title 'Select provider' -Options @('aws','azure','gcp','oci') }; Preflight -provider $Provider; if (-not $Env) { $Env=Select-FromList -Title 'Select environment' -Options @('dev','stage','prod') }; if (-not $Stack) { switch ($Provider) { 'aws'{ $Stack=Select-FromList -Title 'Choose stack' -Options @('landing-zone','lns-liftshift-ec2','lns-liftshift-instance') } 'azure'{ $Stack=Select-FromList -Title 'Choose stack' -Options @('landing-zone','lns-liftshift-vm','lns-liftshift-instance') } 'gcp'{ $Stack=Select-FromList -Title 'Choose stack' -Options @('landing-zone','lns-liftshift-vm','lns-liftshift-instance') } 'oci'{ $Stack=Select-FromList -Title 'Choose stack' -Options @('landing-zone','lns-liftshift-instance') } } } }
Invoke-Bootstrap -provider $Provider
Run-TGorTF -provider $Provider -env $Env -stack $Stack
Write-Host "Done."