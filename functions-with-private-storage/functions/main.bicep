param stName string
param subnetId string
param funcName string
param logName string
param appiName string
param appServicePlanName string

module logAnalytics 'log-analytics.bicep' = {
  name: 'logAnalytics'
  params: {
    name: logName
  }
}

module applicationInsights 'application-insights.bicep' = {
  name: 'applicationInsights'
  params: {
    name: appiName
    logAnalyticsId: logAnalytics.outputs.logAnalyticsWorkspaceId
  }
}

module appServicePlan 'app-service-plan.bicep' = {
  name: 'appServicePlan'
  params: {
    name: appServicePlanName
  }
}

module blobContainer 'blob-container.bicep' = {
  name: 'blobContainer'
  params: {
    stName: stName
    containerName: '${funcName}-deployment'
  }
}

module functions 'function.bicep' = {
  name: 'function'
  params: {
    name: funcName
    location: resourceGroup().location
    stName: stName
    blobContainerName: blobContainer.outputs.blobContainerName
    subnetId: subnetId
    appServicePlanId: appServicePlan.outputs.appServicePlanId
    appiName: applicationInsights.outputs.applicationInsightsName
  }
}
