# Grupo de recursos
$RG="rg-eniessi-peering"
$LOCATION="eastus"

# VNets e subnets
$VNET1="vnet-01"
$VNET1_CIDR="10.1.0.0/16"
$SUBNET1="subnet-01"
$SUBNET1_CIDR="10.1.0.0/24"

$VNET2="vnet-02"
$VNET2_CIDR="172.16.0.0/16"
$SUBNET2="subnet-02"
$SUBNET2_CIDR="172.16.0.0/24"

# VMs
$VM1="vm-01"
$VM2="vm-02"
$VM_SIZE="Standard_B1s"
$ADMIN_USER="useradmin"
$ADMIN_PASS="Admin12345678"

az group create --name $RG --location $LOCATION

# VNet1
az network vnet create --resource-group $RG --name $VNET1 --address-prefix $VNET1_CIDR --subnet-name $SUBNET1 --subnet-prefix $SUBNET1_CIDR

# VNet2
az network vnet create --resource-group $RG --name $VNET2 --address-prefix $VNET2_CIDR --subnet-name $SUBNET2 --subnet-prefix $SUBNET2_CIDR

# VM1
az vm create --resource-group $RG --name $VM1 --vnet-name $VNET1 --subnet $SUBNET1 --image Win2019Datacenter --admin-username $ADMIN_USER --admin-password $ADMIN_PASS --size $VM_SIZE

# VM2
az vm create --resource-group $RG --name $VM2 --vnet-name $VNET2 --subnet $SUBNET2 --image Win2019Datacenter --admin-username $ADMIN_USER --admin-password $ADMIN_PASS --size $VM_SIZE


# VNet1 → VNet2
az network vnet peering create --name 01-to-02 --resource-group $RG --vnet-name $VNET1 --remote-vnet $VNET2 --allow-vnet-access

# VNet2 → VNet1
az network vnet peering create --name 02-to-01 --resource-group $RG --vnet-name $VNET2 --remote-vnet $VNET1 --allow-vnet-access


# Criar NSG para VM1
az network nsg create --resource-group $RG --name nsg-vm1

az network nsg rule create --resource-group $RG --nsg-name nsg-vm1 --name AllowRDP --protocol tcp --direction inbound --priority 100 --source-address-prefixes VirtualNetwork --source-port-ranges "*" --destination-port-ranges 3389 --access Allow

# Associar NSG à subnet VM1
az network vnet subnet update --resource-group $RG --vnet-name $VNET1 --name $SUBNET1 --network-security-group nsg-vm1

# Repetir para VM2
az network nsg create --resource-group $RG --name nsg-vm2

az network nsg rule create --resource-group $RG --nsg-name nsg-vm2 --name AllowRDP --protocol tcp --direction inbound --priority 1000 --source-address-prefixes VirtualNetwork --source-port-ranges "*" --destination-port-ranges 3389 --access Allow

az network vnet subnet update --resource-group $RG --vnet-name $VNET2 --name $SUBNET2 --network-security-group nsg-vm2
