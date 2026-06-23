param location string = resourceGroup().location
param vnetId string
param subnetId string
param stId string

param subresourceNames array = [
  'blob'
  'file'
  'queue'
  'table'
]

resource privateEndpoints 'Microsoft.Network/privateEndpoints@2025-05-01' = [
  for subresourceName in subresourceNames: {
    name: 'pep-${subresourceName}'
    location: location
    properties: {
      subnet: {
        id: subnetId
      }
      privateLinkServiceConnections: [
        {
          name: '${stId}-${subresourceName}-pls-connection'
          properties: {
            privateLinkServiceId: stId
            groupIds: [
              subresourceName
            ]
          }
        }
      ]
    }
  }
]

resource privateDnsZones 'Microsoft.Network/privateDnsZones@2024-06-01' = [
  for subresourceName in subresourceNames: {
    name: 'privatelink.${subresourceName}.core.windows.net'
    location: 'global'
  }
]

resource vnetLinks 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2024-06-01' = [
  for (subresourceName, index) in subresourceNames: {
    parent: privateDnsZones[index]
    name: 'vnet-link'
    location: 'global'
    properties: {
      virtualNetwork: {
        id: vnetId
      }
      registrationEnabled: false
    }
  }
]

resource privateDnsZoneGroups 'Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2025-05-01' = [
  for (subresourceName, index) in subresourceNames: {
    parent: privateEndpoints[index]
    name: 'default'
    properties: {
      privateDnsZoneConfigs: [
        {
          name: 'default'
          properties: {
            privateDnsZoneId: privateDnsZones[index].id
          }
        }
      ]
    }
  }
]
