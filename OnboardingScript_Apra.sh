# Add the service principal application ID and secret here
ServicePrincipalId="d46d55a9-e3a9-4245-8efe-d6b3a0e126c6";
ServicePrincipalClientSecret="AyQ8Q~3u0MlUaDBq7swhPOoLMMk3cEu9t0VBja1J";


export subscriptionId="c14ef869-2196-43b7-bfb8-9f89507108e9";
export resourceGroup="rg-apra-main-prod";
export tenantId="33b6974c-10d0-4249-952e-28a12f5f2202";
export location="italynorth";
export authType="principal";
export correlationId="12fc9eaf-7030-4b76-a1b5-dbc11ea8014e";
export cloud="AzureCloud";


# Download the installation package
LINUX_INSTALL_SCRIPT="/tmp/install_linux_azcmagent.sh"
if [ -f "$LINUX_INSTALL_SCRIPT" ]; then rm -f "$LINUX_INSTALL_SCRIPT"; fi;
output=$(wget https://gbl.his.arc.azure.com/azcmagent-linux -O "$LINUX_INSTALL_SCRIPT" 2>&1);
if [ $? != 0 ]; then wget -qO- --method=PUT --body-data="{\"subscriptionId\":\"$subscriptionId\",\"resourceGroup\":\"$resourceGroup\",\"tenantId\":\"$tenantId\",\"location\":\"$location\",\"correlationId\":\"$correlationId\",\"authType\":\"$authType\",\"operation\":\"onboarding\",\"messageType\":\"DownloadScriptFailed\",\"message\":\"$output\"}" "https://gbl.his.arc.azure.com/log" &> /dev/null || true; fi;
echo "$output";

# Install the hybrid agent
bash "$LINUX_INSTALL_SCRIPT";
sleep 5;

# Run connect command
sudo azcmagent connect --service-principal-id "$ServicePrincipalId" --service-principal-secret "$ServicePrincipalClientSecret" --resource-group "$resourceGroup" --tenant-id "$tenantId" --location "$location" --subscription-id "$subscriptionId" --cloud "$cloud" --tags 'Contact=marco.tonti@vargroup.com,LegalEntity=apra,ArcSQLServerExtensionDeployment=Disabled' --correlation-id "$correlationId";
