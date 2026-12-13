# :arrows_clockwise: AsBuiltReport Plaster Template Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- New modules get a `Samples\README.md`, so the `Samples` folder is kept in git (it was empty and never committed), with how to generate and clean sample reports
- The README of a new module has Sample Reports and Known Issues sections with their brand section icons
- New modules get `Tests\LocalizationData.Tests.ps1`, which checks that every function reads its own language file section, that every string it reads exists in en-US, and that every other language has the same sections and keys
- The starter tests of a new module also check the folder structure, `Get-Abr` naming of private functions, the Report settings in the JSON, InfoLevel values of 0 to 5, true or false HealthCheck values, that every InfoLevel and HealthCheck setting is read by the code, and PSScriptAnalyzer with no errors or warnings
- The PSScriptAnalyzer settings of a new module enable `PSUseCompatibleSyntax` for the PowerShell editions it supports (5.1, 7.0 or both), so syntax that one of them cannot parse is caught before release. They come from the new `AsBuiltReport.Plaster.Template.PSScriptAnalyzerSettings.psd1`; `.github\workflows\PSScriptAnalyzerSettings.psd1` now only configures this repository's own lint

### Changed

- The CHANGELOG of a new module starts with an `[Unreleased]` section, with a note to rename it to the module version on release
- New modules require AsBuiltReport.Core 1.6.5 or later (previously 1.6.2)
- The main function of a new module documents each target in a `try`/`catch`, so a target that cannot be documented is named in the report with the reason, and the remaining targets are still documented
- The main function reads its strings from `$reportTranslate`, which AsBuiltReport.Core loads, in place of the commented `Import-LocalizedData` example. The language file has a new `InvokeAsBuiltReport<Vendor><Product>` section for them
- The parameter comment in the main function lists the parameters New-AsBuiltReport can pass (`UseInteractiveAuth`, `Token` and `TokenParameters`) in place of "Do not remove or add to these parameters"
- The example private function of a new module follows the report module guide: `begin`/`process`/`end` blocks and no parameters, its strings loaded from its own language file section in `begin`, data collected before any PScribo output, a `[PSCustomObject]` table with `$TableParams`, a caption and sorting, a health check example using `HealthCheck.Example.Status`, and a warning when collection fails. The main function now calls it
- The language file of a new module has a section for the example function in place of the unused generic `GetAbrFunctionName` section, and explains how sections are named
- `IconUri` in the PSD1 manifest templates is now blank and commented out
- The README of a new module now opens with its AsBuiltReport brand banner, rendered centrally in the [`.github`](https://github.com/AsBuiltReport/.github/tree/main/generator) repo, in place of the small organisation logo. The banner also links to the website, which the old logo did not.
- README section headings in a new module use the AsBuiltReport [section icons](https://github.com/AsBuiltReport/.github/tree/main/assets/section-icons) in place of emoji
- README badges in a new module use the brand palette: link blue for the version, console blue for downloads and contributors, highlighter for the platform

### Fixed

- The Pester workflow of a new module is valid. GitHub rejected the whole file because each step set `shell: ${{ matrix.shell }}`, which steps do not allow, so the tests never ran. The shell is now set once in the job's `defaults`. The job is skipped in this repository, whose test files are templates
- The `.gitignore` of a new module no longer ignores `.gitignore` itself
- `Invoke-Tests.ps1` reads the Pester 5 code coverage properties, so the coverage summary no longer shows zero commands or divides by zero, and it fails the run when a test file cannot be loaded, which Pester counts as a failed container rather than a failed test
- The PSM1 of a new module no longer exports its private functions. It loads `Src\Public` and `Src\Private` with `Join-Path`, so paths also resolve on Linux and macOS, warns instead of erroring when a file fails to load, and leaves exports to `FunctionsToExport` in the manifest. A new Pester test checks that only the `Invoke-` function is exported
- The Pester workflow of a new module installs AsBuiltReport.Core 1.6.5, the version its manifest requires, instead of 1.5.0
- `Invoke-Tests.ps1` installs AsBuiltReport.Core, which the starter tests import, so the tests also run on a machine without it
- The Pester workflow and `Invoke-Tests.ps1` stay on Pester 5, as Pester 6 changes defaults the tests rely on, and skip the publisher check that blocks updating the Pester 3.4 that ships with Windows. Both resolve an exact Pester version before installing it, as older PowerShellGet releases do not reliably install a version range
- `Invoke-Tests.ps1` stops with an error when a required module cannot be installed or loaded, or Pester returns no results, instead of reporting that all tests passed
- `Invoke-Tests.ps1` only counts a required module as installed when `Import-Module` can load it by name, so a module folder nested inside a git clone on `PSModulePath` no longer stops the Gallery version being installed. On Windows it adds the current user's module folder to `PSModulePath` for the test run when it is missing, which Windows PowerShell 5.1 does when a user-level `PSModulePath` variable is set
- The HealthCheck example rows in a new module's README use the central [highlight swatches](https://github.com/AsBuiltReport/.github/tree/main/assets/highlight-swatches) in place of images from `place-hold.it`, which no longer load

### Removed

- `AsBuiltReport.png` icon asset is no longer deployed to new modules
- The README of a new module no longer has a `<Vendor> <Product> As Built Report` title heading, which the banner repeats
- The README of a new module no longer has the X (Twitter) follow @AsBuiltReport badge

## [1.1.0] - 2026-05-06

### Added

- `CompanyName` parameter — optional text prompt (defaults to `Unknown`); written as an active field in the generated PSD1
- `PowerShellVersion` choice parameter — three options (`Windows PowerShell 5.1 only`, `PowerShell 7+ only`, `Windows PowerShell 5.1 and PowerShell 7+`) driving both `PowerShellVersion` and `CompatiblePSEditions` in the generated module manifest
- Three PSD1 manifest template variants (`PS51`, `PS7`, `PS51AndPS7`) deployed conditionally via the manifest `condition` attribute
- Starter private function template (`Src\Private\Get-AbrExample.ps1`) deployed as `Get-Abr<VendorName><ProductName>Example.ps1`
- Starter Pester 5 test template (`Tests\PlasterTemplate.Tests.ps1`) deployed as `<ModuleName>.Tests.ps1`
- `AsBuiltReport.png` icon asset
- Repo `.gitignore` excluding Claude, temp files, OS and IDE artifacts
- README rewritten with parameter table, PowerShell edition choices, scaffolded structure tree, example output, and next-steps guidance

### Changed

- `PowerShellVersion` parameter changed from free-text to 3-way choice; default is `PowerShell 7+ only`
- `<newModuleManifest>` replaced by hand-crafted `<templateFile>` PSD1 variants with full PSGallery metadata (`Tags`, `LicenseUri`, `ProjectUri`, `IconUri`, `ReleaseNotes`), `RequiredModules` pinned to `AsBuiltReport.Core 1.6.2`, and `FunctionsToExport` pre-populated
- Language file expanded from 4 to 9 en-US string stubs (`InfoLevel`, `Collecting`, `Found`, `NotFound`, `Connected`, `Skipped`, `HealthCheck`, `ParagraphDetail`, `ParagraphSummary`)
- Invoke function template updated with commented example section inside the `foreach` loop
- JSON config template: removed duplicate `_comment_` key; added `Example` entries under `InfoLevel` and `HealthCheck`
- PlasterManifest.xml version bumped `1.0.0` → `1.1.0`

### Fixed

- `.github\workflows\PSScriptAnalyzer.yml`: `actions/checkout@v6` → `actions/checkout@v4`
- `.github\workflows\Release.yml`: `Test-ModuleManifest` and `Publish-Module` paths corrected to target the inner module folder

## [1.0.0] - 2021-06-28

### Added

- Initial release
