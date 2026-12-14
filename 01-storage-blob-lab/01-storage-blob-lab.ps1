# Week 1 Lab: Create an Azure Resource Group, Storage Account, and Blob Container
$RG = "rg-refresher-lab"
$LOCATION = "southafricanorth"
$STORAGE = "stblobmahlatse2026"

# 1. Create Resource Group
az group create --name $RG --location $LOCATION

# 2. Create Storage Account
az storage account create --name $STORAGE --resource-group $RG --location $LOCATION --sku Standard_LRS

# 3. Create Blob Container
az storage container create --name "my-first-container" --account-name $STORAGE --auth-mode login

# 4. Clean up all resources when done
az group delete --name $RG --yes --no-wait
