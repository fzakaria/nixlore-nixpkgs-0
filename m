From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: june 2026 releases
Date: Fri, 12 Jun 2026 12:53:23 +0000
Message-ID: <530349.c4691425601@nixpkgs.nixlore.dev>
In-Reply-To: <530349@nixpkgs.nixlore.dev>
References: <530349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530349#issuecomment-4691425601
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530349`
Commit: `7affa3ebd17f3fbb8491706fc1ca084e23b4f29b`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- avalonia
- certdump
- kryptor
- pablodraw

  :x: 7 packages failed to build:

- bicep
- duplicati
- jj-pre-push
- lidarr
- pinta
- pixieditor
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 214 packages built:

- archisteamfarm
- assetripper
- autoPatchcilHook
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie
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
- dotnet-aspnetcore
- dotnet-aspnetcore_10
- dotnet-aspnetcore_11
- dotnet-aspnetcore_9
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime
- dotnet-runtime_10
- dotnet-runtime_11
- dotnet-runtime_9
- dotnet-sdk (dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_3xx.sdk, dotnetCorePackages.sdk_10_0_3xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0_3xx)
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
- dotnetCorePackages.dotnet_10_0_3xx.vmr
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
- dotnetCorePackages.sdk_10_0-bin
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin
- dotnetCorePackages.sdk_8_0-bin
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- ersatztv
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono
- godotPackages_4_5.godot-mono
- ilspycmd
- imewlconverter
- immichframe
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
- pre-commit
- prowlarr
- ps2patchelf
- python313Packages.clr-loader
- python313Packages.pyppeteer-ng
- python313Packages.pythonnet
- python314Packages.pyppeteer-ng
- radarr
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
<pre>/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↓ (actual) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1,4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1.4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↑ (expected) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: Stack Trace: [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWithPreFormatted(String formattedFailReason) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(IEnumerable`1 expected, String because, Object[] becauseArgs) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(Action`1[] elementInspectors) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at Bicep.Cli.UnitTests.Services.ReplEnvironmentTests.LoadFunctions_succeed() in /nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs:line 347 [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr) [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
  Failed! - Failed: 2, Passed: 137, Skipped: 0, Total: 139, Duration: 723ms - Bicep.Cli.UnitTests.dll (net8.0|arm64)
=/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/Bicep.Cli.UnitTests.dll : error run failed: Tests failed: &#x27;/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/TestResults/Bicep.Cli.UnitTests_net8.0_arm64.log&#x27; [net8.0|arm64] [/nix/var/nix/builds/nix-17951-3383115231/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
</pre>

jj-pre-push
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jj_pre_push-0.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jj_pre_push-0.5.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed jj_pre_push-0.5.0-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/39n9mhzhvbbjn5y0gdlnwlj4cd9v1d0r-jj-pre-push-0.5.0/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

lidarr
<pre>should_not_be_valid_if_child_of_windows_folder: windows specific test
12:42:09.6 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
12:42:09.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

12:42:09.6 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
12:42:09.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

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
 Total time: 31,7942 Seconds
=</pre>

pixieditor
<pre>  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/Drawie/src/Drawie.RenderApi/Drawie.RenderApi.csproj (in 3 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Extensions.Runtime/PixiEditor.Extensions.Runtime.csproj (in 143 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/Drawie/src/Drawie.Windowing/Drawie.Windowing.csproj (in 10 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiParser/src/PixiParser/PixiParser.csproj (in 64 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.AnimationRenderer.Core/PixiEditor.AnimationRenderer.Core.csproj (in 5 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Gen/PixiEditor.Gen.csproj (in 155 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiDocks/src/PixiDocks.Core/PixiDocks.Core.csproj (in 1 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiParser/src/PixiParser.Skia/PixiParser.Skia.csproj (in 67 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Platform/PixiEditor.Platform.csproj (in 5 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Platform.Standalone/PixiEditor.Platform.Standalone.csproj (in 6 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.PixiAuth/PixiEditor.PixiAuth.csproj (in 1 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/Drawie/src/Drawie.RenderApi.Vulkan/Drawie.RenderApi.Vulkan.csproj (in 9 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.OperatingSystem/PixiEditor.OperatingSystem.csproj (in 2 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.AnimationRenderer.FFmpeg/PixiEditor.AnimationRenderer.FFmpeg.csproj (in 23 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiDocks/src/PixiDocks.Avalonia/PixiDocks.Avalonia.csproj (in 38 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.WasmApi.Gen/PixiEditor.WasmApi.Gen.csproj (in 23 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.ChangeableDocument.Gen/PixiEditor.ChangeableDocument.Gen.csproj (in 35 ms).
  Restored /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Extensions.CommonApi.Diagnostics/PixiEditor.Extensions.CommonApi.Diagnostics.csproj (in 67 ms).
  Failed to restore /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor/PixiEditor.csproj (in 140 ms).
  Failed to restore /nix/var/nix/builds/nix-17951-3383115307/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj (in 180 ms).</pre>
