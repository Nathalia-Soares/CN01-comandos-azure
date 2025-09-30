## Azure CLI ##

Connect-AzAccount

az group create --name RedeExemplo --location eastus

az network vnet create --name MinhaVNet --resource-group RedeExemplo --address-prefix 10.0.0.0/16

az network vnet subnet create --vnet-name MinhaVNet --name SubnetWeb --resource-group RedeExemplo --address-prefix 10.0.1.0/24
az network vnet subnet create --vnet-name MinhaVNet --name SubnetApp --resource-group RedeExemplo --address-prefix 10.0.2.0/24
az network vnet subnet create --vnet-name MinhaVNet --name SubnetDB --resource-group RedeExemplo --address-prefix 10.0.3.0/24

az network nsg create --name NSGWeb --resource-group RedeExemplo

az network nsg rule create --name AllowWebTraffic --nsg-name NSGWeb --resource-group RedeExemplo --priority 100 --source-address-prefixes Internet --destination-port-ranges 80 443 --access Allow --protocol Tcp --direction Inbound


*Instalar modulos do powershell
Install-Module -Name Az -Scope CurrentUser -Repository PSGallery -Force
 
*Conecta sua sessão do PowerShell à sua conta do Azure.
Connect-AzAccount
 
*Lista o resource group
Get-AzResourceGroup
 
*Cria um novo grupo de recursos.
New-AzResourceGroup
 
*Cria uma nova rede virtual.
New-AzVirtualNetwork
 
*Cria uma nova máquina virtual.
New-AzVm

Get-AzLocation | Format-Table Location, DisplayName

Install-WindowsFeature -Name Web-Server -IncludeManagementTools