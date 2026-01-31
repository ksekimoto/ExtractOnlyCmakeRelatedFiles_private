# ExtractOnlyCmakeRelatedFiles.ps1

## Overview

This script extracts only CMake-related files (`.cmake`,
`CMakeLists.txt`) and `.json` files from a specified source directory
and copies them to a destination directory while preserving the original
directory structure.

It is useful for analyzing or sharing only build-related configuration
files from large projects.

------------------------------------------------------------------------

## Features

-   Recursively scans source directories
-   Extracts:
    -   `*.cmake`
    -   `CMakeLists.txt`
    -   `*.json`
-   Preserves directory structure
-   Optional debug logging
-   Built-in version display

------------------------------------------------------------------------

## Requirements

-   Windows PowerShell 5.1 or later
-   Or PowerShell 7.x

------------------------------------------------------------------------

## Usage

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 `
  -Source <SourcePath> `
  -Destination <DestinationPath>
```

### With Debug Log

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 `
  -Source <SourcePath> `
  -Destination <DestinationPath> `
  -DebugLog
```

### Show Version

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 -Version
```

------------------------------------------------------------------------

## Parameters

  Name          Required   Description
  ------------- ---------- ----------------------------------------
  Source        Yes        Source directory to scan
  Destination   Yes        Destination directory for copied files
  DebugLog      No         Enable debug output
  Version       No         Show script version and exit

------------------------------------------------------------------------

## Notes

-   Existing files will be overwritten.
-   Symbolic links are not followed.

------------------------------------------------------------------------

## License

Provided as-is for personal and internal use.
