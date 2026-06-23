using 'main.bicep'

param vnetName = 'vnet-functions-with-private-storage'
param vnetAddressPrefix = '10.100.0.0/16'
param subnetAddressPrefixPrivateEndpointStorage = '10.100.1.0/24'
param subnetAddressPrefixFunctionsIntegration = '10.100.2.0/24'

param logName = 'log-functions-with-private-storage'
