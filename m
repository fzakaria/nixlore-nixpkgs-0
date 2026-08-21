From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2026 releases
Date: Fri, 21 Aug 2026 19:36:21 +0000
Message-ID: <552339.c5374406634@nixpkgs.nixlore.dev>
In-Reply-To: <552339@nixpkgs.nixlore.dev>
References: <552339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552339#issuecomment-5374406634
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552339`
Commit: `590c04c1219fd09696556cb87e7222b8d38707e3`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- bicep
- jj-pre-push
- lidarr
- pixieditor
- radarr
- undertalemodcli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 237 packages built:

- archisteamfarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- changedetection-io
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- depotdownloader
- discordchatexporter-cli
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
- dotnetCorePackages.dotnet_10_0_3xx.aspnetcore
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_3xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_3xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_3xx.runtime
- dotnetCorePackages.sdk_10_0_3xx (dotnetCorePackages.dotnet_10_0_3xx.sdk)
- dotnetCorePackages.dotnet_10_0_3xx.vmr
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
- dotnetCorePackages.sdk_10_0_3xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- duplicati
- empire-compiler
- ersatztv
- fable
- famistudio
- fantomas
- formula
- fracjson
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- ilspycmd
- imewlconverter
- immichframe
- inklecate
- jackett
- jellyfin
- juniper
- knossosnet
- libation
- liborbispkg-pkgtool
- luarenamer
- lubelogger
- marksman
- mesen
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- officecli
- omnisharp-roslyn
- openutau
- patchcil
- pinta
- pre-commit
- prowlarr
- ps2patchelf
- python313Packages.clr-loader
- python313Packages.pyppeteer-ng
- python313Packages.pythonnet
- python314Packages.pyppeteer-ng
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- smtp4dev
- sonarr
- sourcegit
- spotlight-downloader
- steam-lancache-prefill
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
- tshock
- upgrade-assistant
- vrcadvert
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

bicep
<pre>/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↓ (actual) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1,4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1.4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↑ (expected) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: Stack Trace: [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWithPreFormatted(String formattedFailReason) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(IEnumerable`1 expected, String because, Object[] becauseArgs) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(Action`1[] elementInspectors) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at Bicep.Cli.UnitTests.Services.ReplEnvironmentTests.LoadFunctions_succeed() in /nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs:line 347 [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr) [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
  Failed! - Failed: 2, Passed: 137, Skipped: 0, Total: 139, Duration: 677ms - Bicep.Cli.UnitTests.dll (net8.0|arm64)
=/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/Bicep.Cli.UnitTests.dll : error run failed: Tests failed: &#x27;/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/TestResults/Bicep.Cli.UnitTests_net8.0_arm64.log&#x27; [net8.0|arm64] [/nix/var/nix/builds/nix-94828-3269164558/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
</pre>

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
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/is3rqhncbc5wfqhgzp48nfvvg91ppz26-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

lidarr
<pre>should_not_be_valid_if_child_of_windows_folder: windows specific test
19:08:21.1 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
19:08:21.1 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

19:08:21.1 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
19:08:21.1 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 5.1.0.0: Test execution complete
=  Skipped should_not_be_valid_if_child_of_windows_folder [&lt; 1 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [&lt; 1 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [&lt; 1 ms]

Test Run Failed.
Total tests: 3052
     Passed: 3007
     Failed: 2
    Skipped: 43
 Total time: 43,8234 Seconds
=</pre>

pixieditor
<pre>  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.IdentityProvider/PixiEditor.IdentityProvider.csproj (in 13 ms).
/nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/ColorPicker/src/ColorPicker.AvaloniaUI/ColorPicker.AvaloniaUI.csproj (in 22 ms).
  Failed to restore /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.MacOs/PixiEditor.MacOs.csproj (in 18 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Gen/PixiEditor.Gen.csproj (in 639 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/Drawie/src/Drawie.Backend.Core/Drawie.Backend.Core.csproj (in 4 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.IdentityProvider.PixiAuth/PixiEditor.IdentityProvider.PixiAuth.csproj (in 7 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/Drawie/src/Drawie.Numerics/Drawie.Numerics.csproj (in 14 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/Drawie/src/Drawie.RenderApi.OpenGl/Drawie.RenderApi.OpenGl.csproj (in 19 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.AnimationRenderer.FFmpeg/PixiEditor.AnimationRenderer.FFmpeg.csproj (in 155 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/Drawie/src/Drawie.RenderApi.Vulkan/Drawie.RenderApi.Vulkan.csproj (in 29 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/Drawie/src/Drawie.Interop.Avalonia/Drawie.Interop.Avalonia.csproj (in 44 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj (in 31 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Extensions.Runtime/PixiEditor.Extensions.Runtime.csproj (in 50 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Extensions.WasmRuntime/PixiEditor.Extensions.WasmRuntime.csproj (in 49 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Extensions/PixiEditor.Extensions.csproj (in 270 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiDocks/src/PixiDocks.Avalonia/PixiDocks.Avalonia.csproj (in 168 ms).
  Restored /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Extensions.CommonApi.Diagnostics/PixiEditor.Extensions.CommonApi.Diagnostics.csproj (in 300 ms).
  Failed to restore /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj (in 359 ms).
  Failed to restore /nix/var/nix/builds/nix-94828-3269206534/source/src/PixiEditor/PixiEditor.csproj (in 949 ms).</pre>

radarr
<pre>NUnit Adapter 5.1.0.0: Test execution complete
=
Test Run Successful.
Total tests: 4025
     Passed: 3992
    Skipped: 33
 Total time: 49,1602 Seconds
===Test run for /nix/var/nix/builds/nix-94828-3269206616/source-patched/_tests/net8.0/osx-arm64/Radarr.Host.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
=Error: [/nix/store/l95wwlkvswr8vhrdjc33xq6z7vp2iixl-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-8.0.30/share/nuget/packages/runtime.osx-arm64.microsoft.netcore.dotnethost/8.0.30/runtimes/osx-arm64/native/host/fxr] does not exist
Failed to resolve libhostfxr.dylib [not found]. Error code: 0x80008083
Testhost process for source(s) &#x27;/nix/var/nix/builds/nix-94828-3269206616/source-patched/_tests/net8.0/osx-arm64/Radarr.Host.Test.dll&#x27; exited with error: Error: [/nix/store/l95wwlkvswr8vhrdjc33xq6z7vp2iixl-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-8.0.30/share/nuget/packages/runtime.osx-arm64.microsoft.netcore.dotnethost/8.0.30/runtimes/osx-arm64/native/host/fxr] does not exist
Failed to resolve libhostfxr.dylib [not found]. Error code: 0x80008083
. Please check the diagnostic logs for more information.

Test Run Aborted.
=</pre>

undertalemodcli
<pre>  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestStringOptimization [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestLocalFuncReferencesInDeclHeader [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestRoomInstanceIdsMid [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestFunctionScriptReferencesNewGlobalScript [2 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestArrayOwnersNewArrayInVarCall [&lt; 1 ms]
[xUnit.net 00:00:00.19]   Finished:    UnderanalyzerTest
=  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestOldFunctionResolution [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestTryBreakFixed [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestOldVariableCallsError [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestReadOnlyError [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewSetStatic [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestTrySwitchBreak [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewRepeatGeneration [&lt; 1 ms]

Test Run Failed.
Total tests: 480
     Passed: 479
     Failed: 1
 Total time: 0,4019 Seconds
=</pre>
