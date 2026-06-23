param vnetName string
param vnetAddressPrefix string
param subnetAddressPrefixPrivateEndpointStorage string
param subnetAddressPrefixFunctionsIntegration string
module vnet 'network/virtual-network.bicep' = {
  name: 'vnet-deploy'
  params: {
    name: vnetName
    vnetAddressPrefix: vnetAddressPrefix
    subnetAddressPrefixPrivateEndpointStorage: subnetAddressPrefixPrivateEndpointStorage
    subnetAddressPrefixFunctionsIntegration: subnetAddressPrefixFunctionsIntegration
  }
}

param stName string = 'st${uniqueString(resourceGroup().name)}'
module storage 'storage/main.bicep' = {
  name: 'storage-deploy'
  params: {
    stName: stName
    vnetId: vnet.outputs.vnetId
    subnetId: vnet.outputs.subnetIdPrivateEndpointStorage
  }
}

param funcName string = 'func-${uniqueString(resourceGroup().name)}'
param logName string
param appiName string = 'appi-${funcName}'
param appServicePlanName string = 'asp-${funcName}'
module functions 'functions/main.bicep' = {
  name: 'functions-deploy'
  params: {
    stName: stName
    logName: logName
    funcName: funcName
    subnetId: vnet.outputs.subnetIdFunctionsIntegration
    appiName: appiName
    appServicePlanName: appServicePlanName
  }
  dependsOn: [
    storage
  ]
}
