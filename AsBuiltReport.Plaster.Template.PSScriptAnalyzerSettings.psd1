@{
    ExcludeRules = @(
        'PSUseToExportFieldsInManifest',
        'PSReviewUnusedParameter',
        'PSUseDeclaredVarsMoreThanAssignments',
        'PSAvoidGlobalVars'
    )
    Rules = @{
        # Only allow syntax that every PowerShell edition this module supports understands.
        PSUseCompatibleSyntax = @{
            Enable = $true
<%
    switch ($PLASTER_PARAM_PowerShellVersion) {
        'PS51' { "            TargetVersions = @('5.1')" }
        'PS7' { "            TargetVersions = @('7.0')" }
        default { "            TargetVersions = @('5.1', '7.0')" }
    }
%>
        }
    }
}
