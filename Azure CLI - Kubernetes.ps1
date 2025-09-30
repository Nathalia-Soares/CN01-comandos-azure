## KUBERNETES ##

az group create --name LocadoraVeiculosRG --location canadacentral
 
az provider register --namespace Microsoft.ContainerRegistry

az provider show --namespace Microsoft.ContainerRegistry --query "registrationState"
 
az acr create --resource-group LocadoraVeiculosRG --name locadoraacr --sku Basic
 
az acr login --name locadoraacr

# Rodar os comando dentro da pasta onde está a aplicacao e o Dockerfile

docker build -t locadora-veiculos:v1 .

docker tag locadora-veiculos:v1 locadoraacr.azurecr.io/locadora-veiculos:v1

docker push locadoraacr.azurecr.io/locadora-veiculos:v1

az aks create --resource-group LocadoraVeiculosRG --name locadoraveiculoscluster --node-count 1 --generate-ssh-keys
 
az aks get-credentials --resource-group LocadoraVeiculosRG --name locadoraveiculoscluster

az aks update --name locadoraveiculoscluster --resource-group LocadoraVeiculosRG --attach-acr locadoraacr
 
kubectl get nodes
 
kubectl apply -f aks-store-quickstart.yaml
 
kubectl get pods
 
kubectl get service store-front --watch