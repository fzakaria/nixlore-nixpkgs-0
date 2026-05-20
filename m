From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: may 2026 releases
Date: Wed, 20 May 2026 13:00:01 +0000
Message-ID: <519768.c4498640036@nixpkgs.nixlore.dev>
In-Reply-To: <519768@nixpkgs.nixlore.dev>
References: <519768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519768#issuecomment-4498640036
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519768`
Commit: `fcf72d2db42bb0d9ed1a24bd501e037776bac974`

---
### `aarch64-darwin`

  :fast_forward: 17 packages marked as broken and skipped:

- dotnet-aspnetcore_6
- dotnet-aspnetcore_7
- dotnet-runtime_6
- dotnet-runtime_7
- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.aspnetcore_6_0-bin
- dotnetCorePackages.aspnetcore_7_0-bin
- dotnetCorePackages.runtime_6_0-bin
- dotnetCorePackages.runtime_7_0-bin
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin

  :x: 7 packages failed to build:

- jellyfin
- jj-pre-push
- lidarr
- pinta
- pixieditor
- tone
- tt-smi

  :white_check_mark: 232 packages built:

- archisteamfarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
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
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_3xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_3xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_3xx)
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
- dotnetCorePackages.dotnet_10_0_2xx.aspnetcore
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.runtime
- dotnetCorePackages.sdk_10_0_2xx (dotnetCorePackages.dotnet_10_0_2xx.sdk)
- dotnetCorePackages.dotnet_10_0_2xx.vmr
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
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_3xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_10_0_2xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- duplicati
- ersatztv
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- ilspycmd
- imewlconverter
- immichframe
- jackett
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
- torrentstream
- tshock
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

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
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/ny1dz0mldjx52d39k8blim4nyd46qjh5-jj-pre-push-0.5.0/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

lidarr
<pre>should_not_be_valid_if_child_of_windows_folder: windows specific test
11:36:02.0 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
11:36:02.0 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

11:36:02.0 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
11:36:02.0 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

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
 Total time: 29,4703 Seconds
=</pre>

pixieditor
<pre>  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.PixiAuth/PixiEditor.PixiAuth.csproj (in 1 ms).
/nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor/PixiEditor.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix [/nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj]
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.OperatingSystem/PixiEditor.OperatingSystem.csproj (in 3 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Platform.Standalone/PixiEditor.Platform.Standalone.csproj (in 7 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/Drawie/src/DrawiEngine/DrawiEngine.csproj (in 2 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/Drawie/src/Drawie.Windowing/Drawie.Windowing.csproj (in 4 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Gen/PixiEditor.Gen.csproj (in 173 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/Drawie/src/Drawie.RenderApi/Drawie.RenderApi.csproj (in 3 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.WasmApi.Gen/PixiEditor.WasmApi.Gen.csproj (in 50 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.ChangeableDocument.Gen/PixiEditor.ChangeableDocument.Gen.csproj (in 89 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiParser/src/PixiParser/PixiParser.csproj (in 69 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj (in 8 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiParser/src/PixiParser.Skia/PixiParser.Skia.csproj (in 67 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Extensions.CommonApi.Diagnostics/PixiEditor.Extensions.CommonApi.Diagnostics.csproj (in 127 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Extensions/PixiEditor.Extensions.csproj (in 41 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Extensions.WasmRuntime/PixiEditor.Extensions.WasmRuntime.csproj (in 39 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiDocks/src/PixiDocks.Avalonia/PixiDocks.Avalonia.csproj (in 61 ms).
  Restored /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Extensions.Runtime/PixiEditor.Extensions.Runtime.csproj (in 38 ms).
  Failed to restore /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor/PixiEditor.csproj (in 136 ms).
  Failed to restore /nix/var/nix/builds/nix-54928-2621814113/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj (in 182 ms).</pre>

tt-smi
<pre>adding &#x27;tt_smi/log.py&#x27;
adding &#x27;tt_smi/tt_smi.py&#x27;
adding &#x27;tt_smi/tt_smi_backend.py&#x27;
adding &#x27;tt_smi/tt_smi_style.css&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/METADATA&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/WHEEL&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/entry_points.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/top_level.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.6.0</pre>
