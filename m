From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: october 2026 releases
Date: Tue, 27 Oct 2026 01:05:40 +0000
Message-ID: <579239.c6431144351@nixpkgs.nixlore.dev>
In-Reply-To: <579239@nixpkgs.nixlore.dev>
References: <579239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579239#issuecomment-6431144351
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579239`
Commit: `d1382e429e97772a14fbf023b0790d4a4276ca74`

---
### `aarch64-darwin`

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 9 packages failed to build:

- bicep
- discordchatexporter-desktop
- duplicati
- jellyfin
- lidarr
- jj-pre-push
- python313Packages.clr-loader
- python313Packages.pythonnet
- undertalemodcli

  ✅ 222 packages built:

- apps2samsung
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- asn1scc
- archisteamfarm
- azure-artifacts-credprovider
- avalonia-ilspy
- bililiverecorder
- binary-object-scanner
- bicep-lsp
- blendfarm
- azure-functions-core-tools
- boogie (dotnetPackages.Boogie)
- btcpayserver
- bms-to-osu
- ciderpress2
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- btcpayserver-altcoins
- dependency-track
- depotdownloader
- discordchatexporter-cli
- dafny
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- empire-compiler
- ersatztv
- fable
- famistudio
- fantomas
- fracjson
- formula
- garnet
- gh-gei
- fsautocomplete
- git-credential-manager
- github-runner
- godot-mono (godotPackages_4.godot-mono, godotPackages.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- helion
- imewlconverter
- immichframe
- ilspycmd
- inklecate
- jackett
- juniper
- knossosnet
- changedetection-io
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msbuild
- n-m3u8dl-re
- nbxplorer
- msgraph-cli
- obj2tiles
- officecli
- netcoredbg
- omnisharp-roslyn
- patchcil
- pre-commit
- openutau
- ps2patchelf
- prowlarr
- pinta
- python314Packages.pyppeteer-ng
- recyclarr
- radarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- seq-cli
- sbom-tool
- skeditor
- slsk-batchdl
- shoko
- sockseek
- smtp4dev
- sonarr
- sourcegit
- steam-lancache-prefill
- spotlight-downloader
- tests.dotnet.final-attrs.check-output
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
- tests.dotnet.final-attrs.output-matches-const
- python313Packages.pyppeteer-ng
- torrentstream
- tkmm
- tshock
- upgrade-assistant
- whisparr (whisparr_2)
- vrcadvert
- wiseunpacker
- yafc-ce
- whisparr_3
- tone

---

Error logs: `aarch64-darwin`

bicep
<pre>/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:   &quot;…        │ 0.3s     │…&quot; [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:                ↑ (expected). [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed: Stack Trace: [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(String message) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringEqualityStrategy.ValidateAgainstMismatch(IAssertionScope assertion, String subject, String expected) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringValidator.Validate(String subject, String expected) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at FluentAssertions.Primitives.StringAssertions`1.Be(String expected, String because, Object[] becauseArgs) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at Bicep.Cli.UnitTests.Helpers.Deploy.DeploymentRendererTests.Basic_formatting_works() in /nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs:line 75 [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:    at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr) [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:  [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Helpers/Deploy/DeploymentRendererTests.cs(75): error test failed:  [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
  Failed! - Failed: 1, Passed: 73, Skipped: 0, Total: 74, Duration: 1s 222ms - Bicep.Cli.UnitTests.dll (net10.0|arm64)
=/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/bin/Release/net10.0/osx-arm64/Bicep.Cli.UnitTests.dll : error run failed: Tests failed: &#x27;/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/bin/Release/net10.0/osx-arm64/TestResults/Bicep.Cli.UnitTests_net10.0_arm64.log&#x27; [net10.0|arm64] [/nix/var/nix/builds/nix-21985-797617259/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-21985-797617433/nuget.TkiD32/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-21985-797617433/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:05.08</pre>

duplicati
<pre>  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/SQLiteHelper/Duplicati.Library.SQLiteHelper.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/TencentCOS/Duplicati.Library.Backend.TencentCOS.csproj (in 12 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/TahoeLAFS/Duplicati.Library.Backend.TahoeLAFS.csproj (in 7 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Storj/Duplicati.Library.Backend.Storj.csproj (in 12 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/SSHv2/Duplicati.Library.Backend.SSHv2.csproj (in 11 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/SMB/Duplicati.Library.Backend.SMB.csproj (in 10 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/SharePoint/Duplicati.Library.Backend.SharePoint.csproj (in 7 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/S3/Duplicati.Library.Backend.S3.csproj (in 12 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Rclone/Duplicati.Library.Backend.Rclone.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/pCloud/Duplicati.Library.Backend.pCloud.csproj (in 8 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/OneDrive/Duplicati.Library.Backend.OneDrive.csproj (in 8 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/OAuthHelper/Duplicati.Library.OAuthHelper.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/MovistarCloud/Duplicati.Library.Backend.MovistarCloud.csproj (in 8 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Mega/Duplicati.Library.Backend.Mega.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Jottacloud/Duplicati.Library.Backend.Jottacloud.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Idrivee2/Duplicati.Library.Backend.Idrivee2.csproj (in 11 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/GoogleServices/Duplicati.Library.Backend.GoogleServices.csproj (in 10 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/FTP/Duplicati.Library.Backend.FTP.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Filen/Duplicati.Library.Backend.Filen.csproj (in 8 ms).
  Restored /nix/var/nix/builds/nix-21985-797617435/source/Duplicati/Library/Backend/Filejump/Duplicati.Library.Backend.Filejump.csproj (in 10 ms).</pre>

lidarr
<pre>should_not_be_valid_if_child_of_windows_folder: windows specific test
01:01:51.8 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
01:01:51.8 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

01:01:51.8 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
01:01:51.8 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 5.1.0.0: Test execution complete
  Skipped should_not_be_valid_if_child_of_windows_folder [1 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [&lt; 1 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [&lt; 1 ms]
=
Test Run Failed.
Total tests: 3052
     Passed: 3007
     Failed: 2
    Skipped: 43
 Total time: 31,3446 Seconds
=</pre>

jj-pre-push
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jj_pre_push-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jj_pre_push-0.5.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed jj_pre_push-0.5.1-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/0dz6r6wzzn57rfvhh1y6x11fzppz8h1d-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

python313Packages.clr-loader
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h80j6d5pbs22rqc3ndmlzqsq8ldaf021-clr_loader-0.3.1.tar.gz
source root is clr_loader-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1776534490 of file &quot;clr_loader-0.3.1/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-clr-loader-0.3.1: ERROR: pattern net8.0\;netstandard2.0 doesn&#x27;t match anything in file &#x27;example/example.csproj&#x27;</pre>

undertalemodcli
<pre>  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestFunctionScriptReferencesNewGlobalScript [4 ms]
  Passed UnderanalyzerTest.RoundTrip.TestCompoundAssignments [1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestTryDoUntilFinally [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestArrayOwnersNewArrayInVarCall [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestOldFunctionResolution [&lt; 1 ms]
[xUnit.net 00:00:00.33]   Finished:    UnderanalyzerTest
=  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestTryBreakFixed [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestOldVariableCallsError [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestReadOnlyError [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewSetStatic [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestArrayIncrementEvenNewer [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestTrySwitchBreak [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewRepeatGeneration [&lt; 1 ms]

Test Run Failed.
Total tests: 542
     Passed: 540
     Failed: 2
 Total time: 0,5891 Seconds
=</pre>
