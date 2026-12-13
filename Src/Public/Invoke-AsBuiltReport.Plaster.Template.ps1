function Invoke-<%= $PLASTER_PARAM_ModuleName %> {
    <#
    .SYNOPSIS
        PowerShell script to document the configuration of <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> in Word/HTML/Text formats
    .DESCRIPTION
        Documents the configuration of <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> in Word/HTML/Text formats using PScribo.
    .PARAMETER Target
        One or more systems to document.
    .PARAMETER Credential
        The credential used to connect to each target.
    .NOTES
        Author:         <%= $PLASTER_PARAM_Author %>
        Twitter:        @AsBuiltReport
        Github:         AsBuiltReport
        Credits:        Iain Brighton (@iainbrighton) - PScribo module

    .LINK
        https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>
    #>

    # New-AsBuiltReport calls this function with -Target and one of:
    #   -Credential
    #   -UseInteractiveAuth
    #   -Token, plus each key of -TokenParameters as a parameter of its own
    # Keep Target and Credential. Add [Switch] $UseInteractiveAuth, or [String] $Token and a parameter
    # for each TokenParameters key, only if this module supports that authentication method.
    [CmdletBinding()]
    param (
        [String[]] $Target,
        [PSCredential] $Credential
    )

    # Display report module information using Core function
    Write-ReportModuleInfo -ModuleName '<%= $PLASTER_PARAM_VendorName %>.<%= $PLASTER_PARAM_ProductName %>'

    # Import Report Configuration
    $Report = $ReportConfig.Report
    $InfoLevel = $ReportConfig.InfoLevel
    $Options = $ReportConfig.Options

    # AsBuiltReport.Core loads the language file for the report language into $reportTranslate.
    # Each function reads its own section of it.
    $LocalizedData = $reportTranslate.InvokeAsBuiltReport<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>

    # Used to set values to TitleCase where required
    $TextInfo = (Get-Culture).TextInfo

    #region foreach loop
    foreach ($System in $Target) {
        try {
            Write-PScriboMessage ($LocalizedData.Connecting -f $System)

            # Connect to the target system. Use -ErrorAction Stop so a failed connection is handled below.
            # $Connection = Connect-<VendorAPI> -Server $System -Credential $Credential -ErrorAction Stop

            Section -Style Heading1 $System {
                Paragraph ($LocalizedData.ParagraphTarget -f $System)
                BlankLine

                #region Report Sections
                # Call one private Get-Abr function per report section. Each function checks its own
                # InfoLevel, so the order here is the order of the report.
                # Rename Get-Abr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>Example to Get-Abr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %><Component> and
                # add a function in Src\Private for each further section.
                Get-Abr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>Example
                #endregion Report Sections
            }
        } catch {
            # Name the failed target in the report as well as on the console, so a target that cannot be
            # documented neither stops the remaining targets nor leaves an empty report.
            $FailedMessage = $LocalizedData.TargetFailed -f $System, $_.Exception.Message
            Write-PScriboMessage -IsWarning $FailedMessage
            Section -Style Heading1 $System {
                Paragraph $FailedMessage
            }
        } finally {
            # Disconnect from the target system, also when documenting it failed.
            # if ($Connection) { Disconnect-<VendorAPI> -Server $System }
        }
    }
    #endregion foreach loop
}
