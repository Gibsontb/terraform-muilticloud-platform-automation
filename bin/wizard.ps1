# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/wizard.ps1
# Version: 4.2
# Date: 2025-08-13
# ============================================================
[CmdletBinding()]
param()
Write-Host "== Migration Wizard =="
$cloud = Read-Host "Cloud (aws/azure/gcp/oci)"
$env = Read-Host "Env (dev/stage/prod)"
switch ($cloud) {
  'aws' { $stack = Read-Host "Stack (landing-zone/lns-liftshift-ec2/lns-liftshift-instance)" }
  'azure' { $stack = Read-Host "Stack (landing-zone/lns-liftshift-vm/lns-liftshift-instance)" }
  'gcp' { $stack = Read-Host "Stack (landing-zone/lns-liftshift-vm/lns-liftshift-instance)" }
  'oci' { $stack = Read-Host "Stack (landing-zone/lns-liftshift-instance)" }
  default { throw "Unknown cloud" }
}
function Write-Tfvars($path, $content) { $dir = Split-Path $path -Parent; if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }; $content | Out-File -FilePath $path -Encoding utf8 }
switch ("$cloud:$stack") {
  'aws:landing-zone' {
    $name = Read-Host "name"; $region = Read-Host "region"; $cidr = Read-Host "cidr_block (10.0.0.0/16)"; $edge=Read-Host "edge subnet (10.0.0.0/24)"; $app=Read-Host "app subnet (10.0.1.0/24)"
    Write-Tfvars "providers/aws/landing-zone/terraform.auto.tfvars" @"
name = "$name"
region = "$region"
cidr_block = "$($cidr -ne "" ? $cidr : "10.0.0.0/16")"
subnet_edge = "$($edge -ne "" ? $edge : "10.0.0.0/24")"
subnet_app  = "$($app -ne "" ? $app : "10.0.1.0/24")"
"@
  }
  'aws:lns-liftshift-ec2' { 
    $name = Read-Host "name"; $region=Read-Host "region"; $cidr=Read-Host "cidr_block (10.1.0.0/16)"; $it=Read-Host "instance_type (t3.large)"; $key=Read-Host "key_name"
    Write-Tfvars "providers/aws/lns-liftshift-ec2/terraform.auto.tfvars" @"
name = "$name"
region = "$region"
cidr_block = "$($cidr -ne "" ? $cidr : "10.1.0.0/16")"
instance_type = "$($it -ne "" ? $it : "t3.large")"
ami_filter_name = "amzn2-ami-hvm-*-x86_64-gp2"
key_name = "$key"
"@
  }
  'azure:landing-zone' {
    $name=Read-Host "name"; $loc=Read-Host "location"; $as=Read-Host "address_space (10.2.0.0/16)"; $edge=Read-Host "edge subnet (10.2.0.0/24)"; $app=Read-Host "app subnet (10.2.1.0/24)"
    Write-Tfvars "providers/azure/landing-zone/terraform.auto.tfvars" @"
name = "$name"
location = "$loc"
address_space = "$($as -ne "" ? $as : "10.2.0.0/16")"
subnet_edge = "$($edge -ne "" ? $edge : "10.2.0.0/24")"
subnet_app  = "$($app -ne "" ? $app : "10.2.1.0/24")"
principal_object_id = "00000000-0000-0000-0000-000000000000"
"@
  }
  'azure:lns-liftshift-vm' {
    $name=Read-Host "name"; $loc=Read-Host "location"; $as=Read-Host "address_space (10.3.0.0/16)"; $edge=Read-Host "edge subnet (10.3.0.0/24)"; $app=Read-Host "app subnet (10.3.1.0/24)"; $vms=Read-Host "vm_size (Standard_D4s_v5)"; $key=Read-Host "ssh public key"
    Write-Tfvars "providers/azure/lns-liftshift-vm/terraform.auto.tfvars" @"
name = "$name"
location = "$loc"
address_space = "$($as -ne "" ? $as : "10.3.0.0/16")"
subnet_edge = "$($edge -ne "" ? $edge : "10.3.0.0/24")"
subnet_app  = "$($app -ne "" ? $app : "10.3.1.0/24")"
vm_size = "$($vms -ne "" ? $vms : "Standard_D4s_v5")"
admin_username = "ubuntu"
ssh_public_key = "$key"
"@
  }
  'gcp:landing-zone' {
    $name=Read-Host "name"; $proj=Read-Host "project"; $reg=Read-Host "region (us-central1)"; $edge=Read-Host "edge subnet (10.4.0.0/24)"; $app=Read-Host "app subnet (10.4.1.0/24)"; $email=Read-Host "ops email"
    Write-Tfvars "providers/gcp/landing-zone/terraform.auto.tfvars" @"
name = "$name"
project = "$proj"
region = "$($reg -ne "" ? $reg : "us-central1")"
subnet_edge = "$($edge -ne "" ? $edge : "10.4.0.0/24")"
subnet_app  = "$($app -ne "" ? $app : "10.4.1.0/24")"
group_email = "$($email -ne "" ? $email : "ops@yourdomain.tld")"
"@
  }
  'gcp:lns-liftshift-vm' {
    $name=Read-Host "name"; $proj=Read-Host "project"; $reg=Read-Host "region (us-central1)"; $zone=Read-Host "zone (us-central1-a)"; $edge=Read-Host "edge subnet (10.5.0.0/24)"; $app=Read-Host "app subnet (10.5.1.0/24)"; $mt=Read-Host "machine_type (e2-standard-4)"
    Write-Tfvars "providers/gcp/lns-liftshift-vm/terraform.auto.tfvars" @"
name = "$name"
project = "$proj"
region = "$($reg -ne "" ? $reg : "us-central1")"
zone = "$($zone -ne "" ? $zone : "us-central1-a")"
subnet_edge = "$($edge -ne "" ? $edge : "10.5.0.0/24")"
subnet_app  = "$($app -ne "" ? $app : "10.5.1.0/24")"
machine_type = "$($mt -ne "" ? $mt : "e2-standard-4")"
"@
  }
  'oci:landing-zone' {
    $name=Read-Host "name"; $region=Read-Host "region"; $cidr=Read-Host "cidr_block (10.6.0.0/16)"; $ten=Read-Host "tenancy_ocid"; $usr=Read-Host "user_ocid"; $fp=Read-Host "fingerprint"; $key=Read-Host "private_key_path (~/.oci/oci_api_key.pem)"; $comp=Read-Host "compartment_ocid"
    Write-Tfvars "providers/oci/landing-zone/terraform.auto.tfvars" @"
name = "$name"
region = "$region"
cidr_block = "$($cidr -ne "" ? $cidr : "10.6.0.0/16")"
tenancy_ocid = "$ten"
user_ocid = "$usr"
fingerprint = "$fp"
private_key_path = "$($key -ne "" ? $key : "~/.oci/oci_api_key.pem")"
compartment_ocid = "$comp"
"@
  }
  'oci:lns-liftshift-instance' {
    $name=Read-Host "name"; $cidr=Read-Host "cidr_block (10.7.0.0/16)"; $comp=Read-Host "compartment_ocid"; $ten=Read-Host "tenancy_ocid"; $shape=Read-Host "shape (VM.Standard3.Flex)"; $img=Read-Host "image_ocid"; $key=Read-Host "ssh_public_key"
    Write-Tfvars "providers/oci/lns-liftshift-instance/terraform.auto.tfvars" @"
name = "$name"
cidr_block = "$($cidr -ne "" ? $cidr : "10.7.0.0/16")"
compartment_ocid = "$comp"
tenancy_ocid = "$ten"
shape = "$($shape -ne "" ? $shape : "VM.Standard3.Flex")"
image_ocid = "$img"
ssh_public_key = "$key"
"@
  }
  default { throw "Unsupported selection" }
}
Write-Host "[Wizard] Wrote terraform.auto.tfvars for $cloud/$stack. Now run: ./bin/mcp.ps1 -Provider $cloud -Env $env -Stack $stack -UseTerragrunt -Yes

# ---- K8s cluster support ----
if ($stack -eq "k8s-cluster") {
  switch ($cloud) {
    'aws' {
      $name=Read-Host "name"; $region=Read-Host "region"; $kver=Read-Host "k8s_version (1.29)"; $vpc=Read-Host "vpc_id"; $subs=Read-Host "subnet_ids (comma)"; $it=Read-Host "node_instance_type (t3.large)"; $nd=Read-Host "node_desired (1)"
@"
name = "$name"
region = "$region"
k8s_version = "$($kver -ne "" ? $kver : "1.29")"
vpc_id = "$vpc"
subnet_ids = @($(($subs -split ",") | ForEach-Object { '"{0}"' -f ($_.Trim()) }) -join ", ")
node_instance_type = "$($it -ne "" ? $it : "t3.large")"
node_desired = $($nd -ne "" ? $nd : 1)
"@ | Out-File -FilePath "providers/aws/k8s-cluster/terraform.auto.tfvars" -Encoding utf8
    }
    'azure' {
      $name=Read-Host "name"; $loc=Read-Host "location"; $kver=Read-Host "k8s_version (1.29.0)"; $subnet=Read-Host "subnet_id"; $vms=Read-Host "vm_size (Standard_D4s_v5)"; $nc=Read-Host "node_count (2)"
@"
name = "$name"
location = "$loc"
k8s_version = "$($kver -ne "" ? $kver : "1.29.0")"
subnet_id = "$subnet"
vm_size = "$($vms -ne "" ? $vms : "Standard_D4s_v5")"
node_count = $($nc -ne "" ? $nc : 2)
"@ | Out-File -FilePath "providers/azure/k8s-cluster/terraform.auto.tfvars" -Encoding utf8
    }
    'gcp' {
      $name=Read-Host "name"; $proj=Read-Host "project"; $region=Read-Host "region"; $net=Read-Host "network"; $subnet=Read-Host "subnetwork"; $nc=Read-Host "node_count (2)"; $mt=Read-Host "machine_type (e2-standard-4)"
@"
name = "$name"
project = "$proj"
region = "$region"
network = "$net"
subnetwork = "$subnet"
node_count = $($nc -ne "" ? $nc : 2)
machine_type = "$($mt -ne "" ? $mt : "e2-standard-4")"
"@ | Out-File -FilePath "providers/gcp/k8s-cluster/terraform.auto.tfvars" -Encoding utf8
    }
    'oci' {
      $name=Read-Host "name"; $comp=Read-Host "compartment_ocid"; $vcn=Read-Host "vcn_id"; $lbs=Read-Host "lb_subnet_ids (comma)"; $wss=Read-Host "worker_subnet_ids (comma)"; $kver=Read-Host "k8s_version (v1.29.1)"; $sh=Read-Host "shape (VM.Standard3.Flex)"; $nc=Read-Host "node_count (2)"
$lbsArr = $lbs -split "," | ForEach-Object { $_.Trim() }
$wssArr = $wss -split "," | ForEach-Object { $_.Trim() }
@"
name = "$name"
compartment_ocid = "$comp"
vcn_id = "$vcn"
lb_subnet_ids = @($( $lbsArr | ForEach-Object { '"{0}"' -f $_ } ) -join ", ")
worker_subnet_ids = @($( $wssArr | ForEach-Object { '"{0}"' -f $_ } ) -join ", ")
k8s_version = "$($kver -ne "" ? $kver : "v1.29.1")"
shape = "$($sh -ne "" ? $sh : "VM.Standard3.Flex")"
node_count = $($nc -ne "" ? $nc : 2)
"@ | Out-File -FilePath "providers/oci/k8s-cluster/terraform.auto.tfvars" -Encoding utf8
    }
  }
  Write-Host "[Wizard] k8s tfvars written. Apply with: ./bin/mcp.ps1 -Provider $cloud -Env $env -Stack k8s-cluster -UseTerragrunt -Yes"
  exit 0
}

# Storage stacks
switch ("$cloud:$stack") {
  'aws:storage-object' {
@"
name = "$(Read-Host "bucket name")"
region = "$(Read-Host "region")"
versioning = true
lifecycle_days = 30
"@ | Out-File -FilePath "providers/aws/storage-object/terraform.auto.tfvars" -Encoding utf8
  }
  'aws:storage-file' {
    $name=Read-Host "name"; $region=Read-Host "region"; $vpc=Read-Host "vpc_id"; $subs=Read-Host "subnet_ids (comma)"
@"
name = "$name"
region = "$region"
vpc_id = "$vpc"
subnet_ids = @($(($subs -split ",") | ForEach-Object { '"{0}"' -f ($_.Trim()) }) -join ", ")
"@ | Out-File -FilePath "providers/aws/storage-file/terraform.auto.tfvars" -Encoding utf8
  }
  'aws:storage-block' {
    $name=Read-Host "name"; $region=Read-Host "region"; $az=Read-Host "availability zone (e.g. us-east-1a)"; $size=Read-Host "size_gb"; $type=Read-Host "type (gp3)"
@"
name = "$name"
region = "$region"
az = "$az"
size_gb = $size
type = "$($type -ne "" ? $type : "gp3")"
"@ | Out-File -FilePath "providers/aws/storage-block/terraform.auto.tfvars" -Encoding utf8
  }
  'azure:storage-object' {
    $name=Read-Host "name"; $loc=Read-Host "location"; $acc=Read-Host "account_name"; $cont=Read-Host "container"; $rep=Read-Host "replication (LRS/GRS/ZRS)"
@"
name = "$name"
location = "$loc"
account_name = "$acc"
container = "$cont"
replication = "$($rep -ne "" ? $rep : "LRS")"
"@ | Out-File -FilePath "providers/azure/storage-object/terraform.auto.tfvars" -Encoding utf8
  }
  'azure:storage-file' {
    $name=Read-Host "name"; $loc=Read-Host "location"; $acc=Read-Host "account_name"; $share=Read-Host "share_name"; $q=Read-Host "quota_gb (100)"
@"
name = "$name"
location = "$loc"
account_name = "$acc"
share_name = "$share"
quota_gb = $($q -ne "" ? $q : 100)
"@ | Out-File -FilePath "providers/azure/storage-file/terraform.auto.tfvars" -Encoding utf8
  }
  'azure:storage-block' {
    $name=Read-Host "name"; $loc=Read-Host "location"; $rg=Read-Host "resource_group_name"; $size=Read-Host "size_gb"; $sku=Read-Host "sku (Premium_LRS)"
@"
name = "$name"
location = "$loc"
resource_group_name = "$rg"
size_gb = $size
sku = "$($sku -ne "" ? $sku : "Premium_LRS")"
"@ | Out-File -FilePath "providers/azure/storage-block/terraform.auto.tfvars" -Encoding utf8
  }
  'gcp:storage-object' {
    $name=Read-Host "bucket name"; $proj=Read-Host "project"; $loc=Read-Host "location (US)"
@"
name = "$name"
project = "$proj"
location = "$($loc -ne "" ? $loc : "US")"
versioning = true
lifecycle_newer_versions = 10
"@ | Out-File -FilePath "providers/gcp/storage-object/terraform.auto.tfvars" -Encoding utf8
  }
  'gcp:storage-file' {
    $name=Read-Host "name"; $proj=Read-Host "project"; $zone=Read-Host "zone"; $net=Read-Host "network"; $rip=Read-Host "reserved_ip_range (10.0.80.0/29)"
@"
name = "$name"
project = "$proj"
zone = "$zone"
network = "$net"
reserved_ip_range = "$($rip -ne "" ? $rip : "10.0.80.0/29")"
"@ | Out-File -FilePath "providers/gcp/storage-file/terraform.auto.tfvars" -Encoding utf8
  }
  'gcp:storage-block' {
    $name=Read-Host "name"; $proj=Read-Host "project"; $zone=Read-Host "zone"; $size=Read-Host "size_gb"; $type=Read-Host "type (pd-balanced)"
@"
name = "$name"
project = "$proj"
zone = "$zone"
size_gb = $size
type = "$($type -ne "" ? $type : "pd-balanced")"
"@ | Out-File -FilePath "providers/gcp/storage-block/terraform.auto.tfvars" -Encoding utf8
  }
  'oci:storage-object' {
    $name=Read-Host "name"; $comp=Read-Host "compartment_ocid"
@"
name = "$name"
compartment_ocid = "$comp"
"@ | Out-File -FilePath "providers/oci/storage-object/terraform.auto.tfvars" -Encoding utf8
  }
  'oci:storage-file' {
    $name=Read-Host "name"; $comp=Read-Host "compartment_ocid"; $ad=Read-Host "availability_domain"; $sub=Read-Host "subnet_ocid"
@"
name = "$name"
compartment_ocid = "$comp"
availability_domain = "$ad"
subnet_ocid = "$sub"
"@ | Out-File -FilePath "providers/oci/storage-file/terraform.auto.tfvars" -Encoding utf8
  }
  'oci:storage-block' {
    $name=Read-Host "name"; $comp=Read-Host "compartment_ocid"; $ad=Read-Host "availability_domain"; $size=Read-Host "size_gb"
@"
name = "$name"
compartment_ocid = "$comp"
availability_domain = "$ad"
size_gb = $size
"@ | Out-File -FilePath "providers/oci/storage-block/terraform.auto.tfvars" -Encoding utf8
  }
}