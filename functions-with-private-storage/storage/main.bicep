param stName string
param vnetId string
param subnetId string

module storageAccount 'storage-account.bicep' = {
  name: 'storage'
  params: {
    name: stName
  }
}

module privateEndpoint 'private-endpoint.bicep' = {
  name: 'privateEndpoint'
  params: {
    vnetId: vnetId
    subnetId: subnetId
    stId: storageAccount.outputs.stId
  }
}
