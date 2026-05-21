$root = Join-Path $PSScriptRoot ".."
$lib = Join-Path $root "lib"
$configPath = Join-Path $PSScriptRoot "screens_config.json"
$screens = Get-Content $configPath -Raw | ConvertFrom-Json

function Ensure-Dir($path) {
    if (-not (Test-Path $path)) { New-Item -ItemType Directory -Path $path -Force | Out-Null }
}

function Write-File($path, $content) {
    Ensure-Dir (Split-Path $path -Parent)
    [System.IO.File]::WriteAllText($path, $content.TrimStart() + "`n", [System.Text.UTF8Encoding]::new($false))
}

function To-SnakeCase($name) {
    return ($name -creplace '([A-Z])', '_$1').TrimStart('_').ToLower()
}

function Get-RoutePath($feature, $file) {
    $name = $file -replace '_screen$', ''
    switch ($feature) {
        "splash" { return "/" }
        "onboarding" { return "/onboarding/$name" }
        "auth" { return "/auth/$name" }
        "dashboard" { return "/dashboard/$name" }
        default { return "/$feature/$name" }
    }
}

$features = $screens | Select-Object -ExpandProperty feature -Unique

foreach ($f in $features) {
    $base = Join-Path $lib "features\$f"
    foreach ($layer in @("domain/entities", "domain/repositories", "domain/usecases", "data/models", "data/datasources", "data/repositories", "presentation/screens", "presentation/controllers", "presentation/widgets")) {
        Ensure-Dir (Join-Path $base $layer)
    }

    $featPascal = (Get-Culture).TextInfo.ToTitleCase($f) -replace ' ',''
    $repoName = "${f}_repository"
    $repoImpl = "${f}_repository_impl"
    $remoteDs = "${f}_remote_datasource"
    $localDs = "${f}_local_datasource"

    Write-File (Join-Path $base "domain/repositories/${repoName}.dart") @"
import 'package:rhythmquest/core/utils/result.dart';

/// Repository contract for the $f feature.
abstract class ${featPascal}Repository {
  // TODO: Define repository methods.
}
"@

    Write-File (Join-Path $base "data/datasources/${remoteDs}.dart") @"
/// Remote data source for $f feature API calls.
abstract class ${featPascal}RemoteDataSource {
  // TODO: Implement API methods.
}
"@

    Write-File (Join-Path $base "data/datasources/${localDs}.dart") @"
/// Local cache data source for $f feature.
abstract class ${featPascal}LocalDataSource {
  // TODO: Implement cache methods.
}
"@

    Write-File (Join-Path $base "data/repositories/${repoImpl}.dart") @"
import 'package:rhythmquest/features/$f/domain/repositories/${repoName}.dart';

/// Repository implementation for $f feature.
class ${featPascal}RepositoryImpl implements ${featPascal}Repository {
  // TODO: Inject datasources and implement methods.
}
"@

    Write-File (Join-Path $base "domain/usecases/get_${f}_usecase.dart") @"
import 'package:rhythmquest/core/utils/result.dart';
import 'package:rhythmquest/features/$f/domain/repositories/${repoName}.dart';

/// Use case placeholder for $f feature.
class Get${featPascal}UseCase {
  const Get${featPascal}UseCase(this._repository);
  final ${featPascal}Repository _repository;

  // TODO: Implement call method.
}
"@
}

$generatedProviders = @{}

foreach ($s in $screens) {
    $f = $s.feature
    $base = Join-Path $lib "features\$f"
    $className = $s.class
    $fileName = $s.file
    $routePath = Get-RoutePath $f $fileName
    $routeName = $fileName -replace '_screen$',''

    $screenContent = @"
import 'package:flutter/material.dart';

/// Screen Purpose:
/// $($s.purpose)
///
/// Workflow:
/// Previous screen:
/// $($s.previous)
///
/// Next screen:
/// $($s.next)
///
/// Actions available:
/// $($s.actions)
///
/// Expected API calls:
/// $($s.api)
///
/// Analytics events:
/// $($s.analytics)
class $className extends StatelessWidget {
  const $className({super.key});

  static const String routePath = '$routePath';
  static const String routeName = '$routeName';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.shrink(),
    );
  }
}
"@
    Write-File (Join-Path $base "presentation/screens/${fileName}.dart") $screenContent

    if ($s.model -and $s.model -ne "null") {
        $modelPascal = (Get-Culture).TextInfo.ToTitleCase(($s.model -replace '_',' ')) -replace ' ',''
        $modelFile = $s.model
        if (-not (Test-Path (Join-Path $base "data/models/${modelFile}.dart"))) {
            Write-File (Join-Path $base "data/models/${modelFile}.dart") @"
import 'package:equatable/equatable.dart';

/// Data model for $f feature.
class $modelPascal extends Equatable {
  const $modelPascal();

  // TODO: Add fields and fromJson/toJson.

  @override
  List<Object?> get props => [];
}
"@
        }
        if (-not (Test-Path (Join-Path $base "domain/entities/${modelFile}.dart"))) {
            Write-File (Join-Path $base "domain/entities/${modelFile}.dart") @"
import 'package:equatable/equatable.dart';

/// Domain entity for $f feature.
class $modelPascal extends Equatable {
  const $modelPascal();

  // TODO: Add entity fields.

  @override
  List<Object?> get props => [];
}
"@
        }
    }

    $provKey = "$f|$($s.provider)"
    if (-not $generatedProviders.ContainsKey($provKey)) {
        $generatedProviders[$provKey] = $true
        $provName = $s.provider
        $stateClass = (Get-Culture).TextInfo.ToTitleCase(($provName -replace '_provider$','')) + "State"
        Write-File (Join-Path $base "presentation/controllers/${provName}.dart") @"
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controller state for $f feature ($provName).
class $stateClass {
  const $stateClass();

  // TODO: Add state fields.
}

/// Riverpod controller placeholder for $f feature.
class ${stateClass}Notifier extends StateNotifier<$stateClass> {
  ${stateClass}Notifier() : super(const $stateClass());

  // TODO: Implement business logic methods.
}

/// Provider for $f feature presentation layer.
final ${provName}Provider =
    StateNotifierProvider<${stateClass}Notifier, $stateClass>(
  (ref) => ${stateClass}Notifier(),
);
"@
    }
}

Write-Host "Generated $($screens.Count) screens across $($features.Count) features."
