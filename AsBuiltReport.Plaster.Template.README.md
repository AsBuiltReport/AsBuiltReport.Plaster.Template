<!-- ********** DO NOT EDIT THESE LINKS ********** -->
<p align="center">
    <a href="https://www.asbuiltreport.com/">
        <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/repo-banners/<%= $PLASTER_PARAM_ModuleName %>.png" alt="<%= $PLASTER_PARAM_ModuleName %>" width="880"></a>
</p>
<p align="center">
    <a href="https://www.powershellgallery.com/packages/<%= $PLASTER_PARAM_ModuleName %>/" alt="PowerShell Gallery Version">
        <img src="https://img.shields.io/powershellgallery/v/<%= $PLASTER_PARAM_ModuleName %>.svg?color=1F5FD0" /></a>
    <a href="https://www.powershellgallery.com/packages/<%= $PLASTER_PARAM_ModuleName %>/" alt="PS Gallery Downloads">
        <img src="https://img.shields.io/powershellgallery/dt/<%= $PLASTER_PARAM_ModuleName %>.svg?color=012456" /></a>
    <a href="https://www.powershellgallery.com/packages/<%= $PLASTER_PARAM_ModuleName %>/" alt="PS Platform">
        <img src="https://img.shields.io/powershellgallery/p/<%= $PLASTER_PARAM_ModuleName %>.svg?color=FFD02B" /></a>
</p>
<p align="center">
    <a href="https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>/graphs/commit-activity" alt="GitHub Last Commit">
        <img src="https://img.shields.io/github/last-commit/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>/master.svg" /></a>
    <a href="https://raw.githubusercontent.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>/master/LICENSE" alt="GitHub License">
        <img src="https://img.shields.io/github/license/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>.svg" /></a>
    <a href="https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>/graphs/contributors" alt="GitHub Contributors">
        <img src="https://img.shields.io/github/contributors/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>.svg?color=012456"/></a>
</p>

<p align="center">
    <a href='https://ko-fi.com/B0B7DDGZ7' target='_blank'><img height='36' style='border:0px;height:36px;' src='https://ko-fi.com/img/githubbutton_sm.svg' border='0' alt='Want to keep alive this project? Support me on Ko-fi' /></a>
</p>
<!-- ********** DO NOT EDIT THESE LINKS ********** -->

<!-- ********** REMOVE THIS MESSAGE WHEN THE MODULE IS FUNCTIONAL ********** -->
## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/in-development.svg" alt="" width="24" height="24" align="top"> THIS ASBUILTREPORT MODULE IS CURRENTLY IN DEVELOPMENT AND MIGHT NOT YET BE FUNCTIONAL

<%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report is a PowerShell module which works in conjunction with [AsBuiltReport.Core](https://github.com/AsBuiltReport/AsBuiltReport.Core).

[AsBuiltReport](https://github.com/AsBuiltReport/AsBuiltReport) is an open-sourced community project which utilises PowerShell to produce as-built documentation in multiple document formats for multiple vendors and technologies.

Please refer to the AsBuiltReport [website](https://www.asbuiltreport.com) for more detailed information about this project.

# <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/getting-started.svg" alt="" width="28" height="28" align="top"> Getting Started
Below are the instructions on how to install, configure and generate a <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built report.

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/supported-versions.svg" alt="" width="24" height="24" align="top"> Supported Versions
<!-- ********** Update supported <%= $PLASTER_PARAM_ProductName %> versions ********** -->
The <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report supports the following <%= $PLASTER_PARAM_ProductName %> versions;

### PowerShell
This report is compatible with the following PowerShell versions;

<!-- ********** Update supported PowerShell versions ********** -->
| Windows PowerShell 5.1 |    PowerShell 7    |
|:----------------------:|:------------------:|
|   :white_check_mark: or :x:  | :white_check_mark: or :x: |

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/language-support.svg" alt="" width="24" height="24" align="top"> Language Support
<!-- ********** Update supported languages ********** -->
The <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report supports the following languages;

- English (US) (Default)

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/system-requirements.svg" alt="" width="24" height="24" align="top"> System Requirements
<!-- ********** Update system requirements ********** -->
PowerShell 5.1 or PowerShell 7, and the following PowerShell modules are required for generating a <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report.

- [<%= $PLASTER_PARAM_ModuleName %> Module](https://www.powershellgallery.com/packages/AsBuiltReport.<%= $PLASTER_PARAM_VendorName %>.<%= $PLASTER_PARAM_ProductName %>/)

### <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/required-privileges.svg" alt="" width="20" height="20" align="top"> Required Privileges
<!-- ********** Define required privileges ********** -->
<!-- ********** Try to follow best practices to define least privileges ********** -->

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/module-installation.svg" alt="" width="24" height="24" align="top"> Module Installation

### PowerShell
<!-- ********** Add installation for any additional PowerShell module(s) ********** -->
```powershell
# Install
install-module <%= $PLASTER_PARAM_ModuleName %> -Force

# Update
update-module <%= $PLASTER_PARAM_ModuleName %> -Force
```

### GitHub
If you are unable to use the PowerShell Gallery, you can still install the module manually. Ensure you repeat the following steps for the [system requirements](https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>#wrench-system-requirements) also.

1. Download the code package / [latest release](https://github.com/AsBuiltReport/<%= $PLASTER_PARAM_ModuleName %>/releases/latest) zip from GitHub
2. Extract the zip file
3. Copy the folder `<%= $PLASTER_PARAM_ModuleName %>` to a path that is set in `$env:PSModulePath`.
4. Open a PowerShell terminal window and unblock the downloaded files with
    ```powershell
    $path = (Get-Module -Name <%= $PLASTER_PARAM_ModuleName %> -ListAvailable).ModuleBase; Unblock-File -Path $path\*.psd1; Unblock-File -Path $path\Src\Public\*.ps1; Unblock-File -Path $path\Src\Private\*.ps1
    ```
5. Close and reopen the PowerShell terminal window.

_Note: You are not limited to installing the module to those example paths, you can add a new entry to the environment variable PSModulePath if you want to use another path._

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/configuration.svg" alt="" width="24" height="24" align="top"> Configuration

The <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report utilises a JSON file to allow configuration of report information, options, detail and healthchecks.

> [!IMPORTANT]
> Please remember to generate a new report JSON configuration file after each module update to ensure the report functions correctly.

A <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> report configuration file can be generated by executing the following command;
```powershell
New-AsBuiltReportConfig -Report <%= $PLASTER_PARAM_VendorName %>.<%= $PLASTER_PARAM_ProductName %> -FolderPath <User specified folder> -Filename <Optional>
```

Executing this command will copy the default <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> report JSON configuration to a user specified folder.

All report settings can then be configured via the JSON file.

The following provides information of how to configure each schema within the report's JSON file.

<!-- ********** DO NOT CHANGE THE REPORT SCHEMA SETTINGS ********** -->
### Report
The **Report** schema provides configuration of the <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> report information.

| Sub-Schema          | Setting      | Default                                                                            | Description                                                                                     |
|---------------------|--------------|------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| Name                | User defined | <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Report | The name of the As Built Report                                                                 |
| Version             | User defined | 1.0                                                                                | The report version                                                                              |
| Status              | User defined | Released                                                                           | The report release status                                                                       |
| Language            | User defined | en-US                                                                              | The default report language. This can be customised if the report module provides multilingual support |
| ShowCoverPageImage  | true / false | true                                                                               | Toggle to enable/disable the display of the cover page image                                    |
| ShowTableOfContents | true / false | true                                                                               | Toggle to enable/disable table of contents                                                      |
| ShowHeaderFooter    | true / false | true                                                                               | Toggle to enable/disable document headers & footers                                             |
| ShowTableCaptions   | true / false | true                                                                               | Toggle to enable/disable table captions/numbering                                               |

### Options
The **Options** schema allows certain options within the report to be toggled on or off.

<!-- ********** Add/Remove the number of InfoLevels as required ********** -->
### InfoLevel
The **InfoLevel** schema allows configuration of each section of the report at a granular level. The following sections can be set.

There are 6 levels (0-5) of detail granularity for each section as follows;

| Setting | InfoLevel         | Description                                                                                         |
|:-------:|-------------------|-----------------------------------------------------------------------------------------------------|
|    0    | Disabled          | Does not collect or display any information                                                         |
|    1    | Enabled / Summary | Provides summarised information for a collection of objects                                         |
|    2    | Adv Summary       | Provides condensed, detailed information for a collection of objects                                |
|    3    | Detailed          | Provides detailed information for individual objects                                                |
|    4    | Adv Detailed      | Provides detailed information for individual objects, as well as information for associated objects |
|    5    | Comprehensive     | Provides comprehensive information for individual objects, such as advanced configuration settings  |

### Healthcheck
The **Healthcheck** schema is used to toggle health checks on or off.

| Sub-Schema                      | Setting      | Default | Description                                                                  | Highlight                                                                                                   |
|---------------------------------|--------------|---------|------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------|
| Schema1               | true / false | true    | Highlights objects which are in a critical state                          | ![Critical](https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/highlight-swatches/FEDDD7.svg) Critical state           |
| Schema2| true / false | true    | Highlights objects which are in a warning state | ![Warning](https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/highlight-swatches/FFF4C7.svg) Warning state

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/examples.svg" alt="" width="24" height="24" align="top"> Examples
<!-- ********** Add some examples. Use other AsBuiltReport modules as a guide. ********** -->

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/sample-reports.svg" alt="" width="24" height="24" align="top"> Sample Reports
<!-- ********** Link the sample reports in the Samples folder, at least one Word and one HTML report. ********** -->
Sample reports in Word, HTML and Text format are in the [Samples](Samples) folder.

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/known-issues.svg" alt="" width="24" height="24" align="top"> Known Issues
<!-- ********** List known issues and limitations of the module, or state that there are none. ********** -->
