# <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/sample-reports.svg" alt="" width="28" height="28" align="top"> Sample Reports

<!-- ********** Add sample reports to this folder and link them below. Keep this file so the folder stays in the repository. ********** -->
Sample <%= $PLASTER_PARAM_VendorName %> <%= $PLASTER_PARAM_ProductName %> As Built Reports in Word, HTML and Text format.

Generate the samples by running the completed module against a test environment, for example:

```powershell
New-AsBuiltReport -Report <%= $PLASTER_PARAM_VendorName %>.<%= $PLASTER_PARAM_ProductName %> -Target <TestSystem> -Credential (Get-Credential) -Format Word,HTML,Text -OutputFolderPath .\Samples -EnableHealthCheck
```

Before committing a sample, remove or replace anything that identifies a real environment, such as company and host names, IP addresses, serial numbers and licence keys.
