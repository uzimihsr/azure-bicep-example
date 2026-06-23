param name string
param location string = resourceGroup().location
param vnetAddressPrefix string
param subnetAddressPrefixPrivateEndpointStorage string
param subnetAddressPrefixFunctionsIntegration string

resource vnet 'Microsoft.Network/virtualNetworks@2024-07-01' = {
  name: name
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        vnetAddressPrefix
      ]
    }
    subnets: [
      {
        name: 'subnet-pep-storage'
        properties: {
          addressPrefix: subnetAddressPrefixPrivateEndpointStorage
        }
      }
      {
        name: 'subnet-functions-integration'
        properties: {
          addressPrefix: subnetAddressPrefixFunctionsIntegration
          delegations: [
            {
              name: 'microsoft-web-environments'
              properties: {
                serviceName: 'Microsoft.App/environments'
              }
            }
          ]
        }
      }
    ]
  }
}

output vnetId string = vnet.id
output subnetIdPrivateEndpointStorage string = vnet.properties.subnets[0].id
output subnetIdFunctionsIntegration string = vnet.properties.subnets[1].id
