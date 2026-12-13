# PSScriptAnalyzer settings for this repository's own lint workflow.
# New modules get AsBuiltReport.Plaster.Template.PSScriptAnalyzerSettings.psd1 instead, which adds edition checks.
@{
    ExcludeRules = @(
        'PSUseToExportFieldsInManifest',
        'PSReviewUnusedParameter',
        'PSUseDeclaredVarsMoreThanAssignments',
        'PSAvoidGlobalVars'
    )
}