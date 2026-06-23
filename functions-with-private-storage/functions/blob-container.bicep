param stName string
param containerName string

resource st 'Microsoft.Storage/storageAccounts@2026-04-01' existing = {
  name: stName
}

resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2026-04-01' existing = {
  parent: st
  name: 'default'
}

resource blobContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2026-04-01' = {
  parent: blobService
  name: containerName
  properties: {
    publicAccess: 'None'
  }
}

output blobContainerName string = blobContainer.name
