# Functions with private Storage Account

パブリックアクセスを無効にしたStorage Accountを使用してFunctions(Flex Consumption)を作る例  

```bash
rgName='rg-func-with-private-st-01'
location='japaneast'
az group create \
  --name $rgName \
  --location $location

az deployment group create \
  --resource-group $rgName \
  --template-file main.bicep \
  --parameters main.bicepparam
```