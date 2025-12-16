# Terrafrom-files


How to install terraform :

Follow this steps to install terraform 

1: attach role  to the instannce  
or you can configure aws cli -- access key | secret key

2: terraform install on ubuntu 
Go on the official Website for the reference

wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform


## First create a .tf to inintialize or to run this commands


##  Now run this command 

1. terraform init         ## To initilze 

2. terraform plan         ## show the blueprint 

3. terraform appply       ## it will create the resource you have specified

4. terrform destroy       ## it you wnat to delete your resources 



##  Then there are Block types in terrform use to create files

1. Provider : Defines which cloud/platform provider Terraform will interact with.

2. Resource : Used to create something in the cloud (VMs, VPCs, S3 buckets, etc.).

3. Output   : Prints values after terraform apply

4. Variable : Defines input variables.

5. Moudle  :  Calls reusable Terraform code from another folder or registry

6. data   :  Used to read existing information (does NOT create anything)

7. terraform  : Used for backend, required providers, Terraform settings.

## Command

 Import : The terraform import command is used to bring an existing infrastructure resource (created manually or by another tool) into Terraform state, so Terraform can manage it. 

 Taint :  The terraform taint command marks a Terraform-managed resource as tainted (damaged or corrupted), forcing Terraform to destroy and recreate that resource during the next terraform apply. 

 Refresh-only : terraform apply -refresh-only updates the Terraform state file to match the real infrastructure, without making any changes to the actual resources.

Replace :  terraform apply -replace forces Terraform to destroy and recreate a specific resource, even if there are no configuration changes.



##  Loops 
 
1. Count : Creates resources based on a number.

2. For  : Used to transform data, not create resources.

3. For each : Creates resources using a map or set (recommended over count).



##  Provisioner

1. File : Copies files from local → remote resource

2. Remote exec :  Runs commands on the local machine

3. Local exec : Runs commands on the remote resource



