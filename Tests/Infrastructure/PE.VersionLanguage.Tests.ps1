# SPDX-License-Identifier: MIT

Describe 'PE version language readers' -Tag Unit {
  BeforeAll {
    $Root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
    Import-Module "$Root/Plugins/Installer.Toolkit/Libraries/Infrastructure/PE.psm1" -ErrorAction Stop
    $Script:VersionedPath = Join-Path $env:SystemRoot 'System32\cmd.exe'
  }

  It 'reads the language identifiers a version resource states' {
    $Translations = @(Get-PEVersionTranslation -Path $Script:VersionedPath)

    $Translations.Count | Should -BeGreaterThan 0
    $Translations[0].LanguageId | Should -BeGreaterThan 0
    $Translations[0].CodePage | Should -BeGreaterThan 0
  }

  It 'names the stated language as a culture' {
    Get-PEVersionLanguage -Path $Script:VersionedPath | Should -Match '^[a-z]{2,3}(-[A-Za-z0-9]+)*$'
  }
}
