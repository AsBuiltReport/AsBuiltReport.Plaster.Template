# culture = 'en-US'
@{
# One section per function, named after the function without the hyphens:
# Invoke-AsBuiltReport.Vendor.Product reads InvokeAsBuiltReportVendorProduct, Get-AbrVendorThing reads GetAbrVendorThing.
# When you rename the example function, rename its section to match.
# Use the placeholders {0}, {1}, etc. for dynamic values: ($LocalizedData.Collecting -f $System)
# Keep the keys identical in every language file of the module.
# Refer to the AsBuiltReport website for more information on creating report modules:
# https://www.asbuiltreport.com/dev-guide/creating-a-report-module/
InvokeAsBuiltReport<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %> = ConvertFrom-StringData @'
    Connecting      = Connecting to {0}.
    ParagraphTarget = The following sections detail the configuration of {0}.
    TargetFailed    = Unable to document {0}: {1}
'@

GetAbr<%= $PLASTER_PARAM_VendorName %><%= $PLASTER_PARAM_ProductName %>Example = ConvertFrom-StringData @'
    InfoLevel    = Example InfoLevel set at {0}.
    Collecting   = Collecting example information from {0}.
    NotFound     = No example information found on {0}.
    ErrorMessage = Unable to collect example information from {0}: {1}
    Heading      = Example
    Paragraph    = The following table summarizes the example objects of {0}.
    TableHeading = Example Objects
    Name         = Name
    Status       = Status
'@
}