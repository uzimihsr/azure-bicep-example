param name string
param location string = resourceGroup().location
param logAnalyticsId string
resource applicationInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: name
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logAnalyticsId
    DisableLocalAuth: true
  }
}

output applicationInsightsName string = applicationInsights.name
