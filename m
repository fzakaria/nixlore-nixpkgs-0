From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2025 releases
Date: Fri, 08 Aug 2025 13:10:15 +0000
Message-ID: <431468.c3167859718@nixpkgs.nixlore.dev>
In-Reply-To: <431468@nixpkgs.nixlore.dev>
References: <431468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431468#issuecomment-3167859718
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431468`
Commit: `283f9c0ab16f4039f9d93142655fa55bb37dd559`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 2 packages failed to build:

- discordchatexporter-cli
- knossosnet

  :white_check_mark: 126 packages built:

- ArchiSteamFarm
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- depotdownloader
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- imewlconverter
- jackett
- jellyfin
- juniper
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- patchcil
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- radarr
- recyclarr
- rockstarlang
- roslyn-ls
- ryubing
- rzls
- seq-cli
- skeditor
- smtp4dev
- sonarr
- sourcegit
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 166 ms).
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 167 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.61</pre>

knossosnet
<pre>/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  VP.NET -> /private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/VP.NET/bin/Release/net8.0/VP.NET.dll

Build FAILED.

/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The "GenerateDepsFile" task failed unexpectedly. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file '/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json' because it is being used by another process. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64& fileLength, UnixFileMode& filePermissions) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64& fileLength, UnixFileMode& filePermissions, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lxcl026011x2lagyi53kc6r7yhadlvfc-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.36</pre>
