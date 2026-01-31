# ExtractOnlyCmakeRelatedFiles.ps1

## 概要

本スクリプトは、指定したディレクトリから CMake 関連ファイルおよび JSON
ファイルのみを抽出し、フォルダ構成を維持したままコピーします。

大規模プロジェクトの設定ファイル整理に便利です。

------------------------------------------------------------------------

## 主な機能

-   再帰的に検索
-   抽出対象
    -   `*.cmake`
    -   `CMakeLists.txt`
    -   `*.json`
-   フォルダ構成を保持
-   デバッグログ対応
-   バージョン表示機能

------------------------------------------------------------------------

## 動作環境

-   Windows PowerShell 5.1 以降
-   または PowerShell 7.x

------------------------------------------------------------------------

## 使い方

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 `
  -Source <ソースパス> `
  -Destination <出力先パス>
```

### デバッグログ付き

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 `
  -Source <ソースパス> `
  -Destination <出力先パス> `
  -DebugLog
```

### バージョン表示

``` powershell
powershell.exe -ExecutionPolicy Bypass -File ExtractOnlyCmakeRelatedFiles.ps1 -Version
```

------------------------------------------------------------------------

## パラメータ

  名前          必須     説明
  ------------- -------- ----------------
  Source        はい     検索元フォルダ
  Destination   はい     出力先フォルダ
  DebugLog      いいえ   デバッグ表示
  Version       いいえ   バージョン表示

------------------------------------------------------------------------

## 注意事項

-   同名ファイルは上書きされます。
-   シンボリックリンクは対象外です。

------------------------------------------------------------------------

## ライセンス

個人利用・社内利用向けに提供されます。
