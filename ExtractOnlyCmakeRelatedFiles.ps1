<#
.SYNOPSIS
Extracts only .json, .cmake, and CMakeLists.txt files from a given source folder to a destination folder,
preserving the original folder structure.

.DESCRIPTION
This script recursively scans the specified -Source directory for files ending in .json, .cmake, or named CMakeLists.txt.
It copies only those files to the specified -Destination directory, maintaining the original folder hierarchy.
Optionally, debug information can be printed with the -DebugLog switch.

.PARAMETER Source
The path to the source directory to search for files.

.PARAMETER Destination
The path to the destination directory where matching files will be copied.

.PARAMETER DebugLog
Optional. If specified, outputs detailed debug information during execution.

.PARAMETER Version
Optional. If specified, prints the script version and exits.

.EXAMPLE
powershell.exe -ExecutionPolicy Bypass -File .\ExtractOnlyCmakeRelatedFiles.ps1 -Source .\nf-interpreter_private\ -Destination .\cmake_files\

.EXAMPLE
powershell.exe -ExecutionPolicy Bypass -File .\ExtractOnlyCmakeRelatedFiles.ps1 -Source .\nf-interpreter_private\ -Destination .\cmake_files\ -DebugLog

.EXAMPLE
powershell.exe -ExecutionPolicy Bypass -File .\ExtractOnlyCmakeRelatedFiles.ps1 -Version

.NOTES
Author: ChatGPT (OpenAI)
Version: 1.0.0
#>

#requires -Version 5.1

param(
    [Parameter(Mandatory = $false)]
    [switch]$Version,

    [Parameter(Mandatory = $true)]
    [string]$Source,

    [Parameter(Mandatory = $true)]
    [string]$Destination,

    [switch]$DebugLog
)

$ScriptVersion = '1.0.0'

if ($Version) {
    Write-Output $ScriptVersion
    exit 0
}

function Write-DebugLog {
    param([string]$Message)
    if ($DebugLog) {
        Write-Host "[DEBUG] $Message"
    }
}

Write-DebugLog "Source: $Source"
Write-DebugLog "Destination: $Destination"

# Convert input path to full path
$Source = (Resolve-Path $Source).Path

# Create destination directory if it does not exist
if (-not (Test-Path -Path $Destination)) {
    Write-DebugLog "Creating destination root directory: $Destination"
    New-Item -ItemType Directory -Path $Destination -Force | Out-Null
}

$Destination = (Resolve-Path $Destination).Path

Write-DebugLog "Resolved Source: $Source"
Write-DebugLog "Resolved Destination: $Destination"

# Recursively search for .json, .cmake, and CMakeLists.txt files
$files = Get-ChildItem -Path $Source -Recurse -Include *.json, *.cmake, CMakeLists.txt -File

Write-DebugLog "Found $($files.Count) files to process."

foreach ($file in $files) {
    Write-DebugLog "Processing: $($file.FullName)"

    try {
        # Get relative path (relative to Source)
        $relativePath = $file.FullName.Substring($Source.Length).TrimStart('\', '/')
        Write-DebugLog "Relative Path: $relativePath"

        if ([string]::IsNullOrWhiteSpace($Destination) -or [string]::IsNullOrWhiteSpace($relativePath)) {
            Write-Warning "Skipping file due to invalid path components."
            continue
        }

        # Destination path (Destination + relative path)
        $destinationPath = Join-Path -Path $Destination -ChildPath $relativePath
        Write-DebugLog "Destination Path: $destinationPath"

        # Destination directory
        $destinationDir = Split-Path -Path $destinationPath -Parent
        Write-DebugLog "Destination Directory: $destinationDir"

        if ([string]::IsNullOrWhiteSpace($destinationDir)) {
            Write-Warning "Split-Path returned null or empty for: $destinationPath"
            continue
        }

        # Create directory if it does not exist
        if (-not (Test-Path -Path $destinationDir)) {
            Write-DebugLog "Creating directory: $destinationDir"
            New-Item -ItemType Directory -Path $destinationDir -Force | Out-Null
        }

        # Copy file
        Write-DebugLog "Copying $($file.FullName) to $destinationPath"
        Copy-Item -Path $file.FullName -Destination $destinationPath -Force
    }
    catch {
        Write-Warning "Error processing file $($file.FullName): $_"
        continue
    }
}
Write-DebugLog "File extraction completed."
