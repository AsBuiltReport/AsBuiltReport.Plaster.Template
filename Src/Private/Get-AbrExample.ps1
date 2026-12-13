function Get-Abr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>Example {
    <#
    .SYNOPSIS
        Used by As Built Report to document <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> example information.
    .DESCRIPTION
        Example report section. Rename this file and function to Get-Abr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %><Component>,
        rename its section in the language file to match, and replace the example data collection.
        Each report section function is self-contained: it collects its data, builds its table objects
        and writes its own PScribo section, so the output of the section can be read in this file alone.
    .NOTES
        Author:         <%= $PLASTER_PARAM_Author %>
        Twitter:        @AsBuiltReport
        Github:         AsBuiltReport
        Credits:        Iain Brighton (@iainbrighton) - PScribo module

    .LINK
        https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>
    #>
    [CmdletBinding()]
    param (
    )

    begin {
        # Strings for this function, from the section of the same name in the language file
        $LocalizedData = $reportTranslate.GetAbr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>Example
        Write-PScriboMessage ($LocalizedData.InfoLevel -f $InfoLevel.Example)
    }

    process {
        if ($InfoLevel.Example -ge 1) {
            try {
                Write-PScriboMessage ($LocalizedData.Collecting -f $System)

                #region Collection
                # Collect all data before any PScribo output. Replace with the vendor command or API call,
                # using -ErrorAction Stop so a failure is handled by the catch block below.
                # $ExampleData = Get-<VendorAPICommand> -Server $System -ErrorAction Stop
                $ExampleData = $null
                #endregion Collection

                if ($ExampleData) {
                    #region Table objects
                    $OutObj = foreach ($Item in $ExampleData) {
                        [PSCustomObject][ordered]@{
                            $LocalizedData.Name = $Item.Name
                            $LocalizedData.Status = $Item.Status
                        }
                    }
                    #endregion Table objects

                    #region Health checks
                    # $Healthcheck is set by AsBuiltReport.Core when the report runs with -EnableHealthCheck
                    if ($Healthcheck.Example.Status) {
                        $OutObj | Where-Object { $_.$($LocalizedData.Status) -ne 'OK' } |
                            Set-Style -Style Warning -Property $LocalizedData.Status
                    }
                    #endregion Health checks

                    Section -Style Heading2 $LocalizedData.Heading {
                        Paragraph ($LocalizedData.Paragraph -f $System)
                        BlankLine

                        # List tables (one object, key-value rows) use ColumnWidths 40, 60.
                        # Multi-row tables like this one use widths that sum to 100.
                        $TableParams = @{
                            Name = "$($LocalizedData.TableHeading) - $System"
                            List = $false
                            ColumnWidths = 50, 50
                        }
                        if ($Report.ShowTableCaptions) {
                            $TableParams['Caption'] = "- $($TableParams.Name)"
                        }
                        $OutObj | Sort-Object -Property $LocalizedData.Name | Table @TableParams
                    }
                } else {
                    Write-PScriboMessage ($LocalizedData.NotFound -f $System)
                }
            } catch {
                Write-PScriboMessage -IsWarning ($LocalizedData.ErrorMessage -f $System, $_.Exception.Message)
            }
        }
    }

    end {}
}
