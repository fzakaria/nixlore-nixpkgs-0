From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: september 2025 releases
Date: Thu, 11 Sep 2025 15:19:25 +0000
Message-ID: <441849.c3281374176@nixpkgs.nixlore.dev>
In-Reply-To: <441849@nixpkgs.nixlore.dev>
References: <441849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441849#issuecomment-3281374176
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441849`
Commit: `bd6a58754f39c80247180aab58d0fbeb3bf06b80`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- am2rlauncher

  :x: 14 packages failed to build:

- avalonia
- boogie (dotnetPackages.Boogie)
- eddie
- msbuild
- networkminer
- prowlarr
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- roslyn
- roslyn-ls
- rzls
- spotlight-downloader

  :white_check_mark: 181 packages built:

- ArchiSteamFarm
- alcom
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- bicep
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- ciderpress2
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.debug
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.debug
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- empire-compiler
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_4.godot-mono, godot_4-mono, godot_4_4-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_4.godot-mono.debug, godot_4-mono.debug, godot_4_4-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_4.godot-mono.man, godot_4-mono.man, godot_4_4-mono.man)
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- hedgemodmanager
- ilspycmd
- imewlconverter
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- juniper
- kavita
- knossosnet
- kryptor
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- lumafly
- marksman
- mesen
- mqttmultimeter
- msbuild-structured-log-viewer
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- nexusmods-app
- nexusmods-app-unfree
- obj2tiles
- omnisharp-roslyn
- opentabletdriver
- openutau
- pablodraw
- patchcil
- pbm
- pinta
- pre-commit
- pre-commit.dist
- ps2patchelf
- pupdate
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- retrospy
- rockstarlang
- ryubing
- sbom-tool
- scarab
- seq-cli
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- sourcegit
- tagger
- technitium-dns-server
- technitium-dns-server-library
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
- v2rayn
- vintagestory
- vrcadvert
- whisparr
- windmill
- wiseunpacker

---

Error logs: `aarch64-linux`

avalonia
<pre>/build/source/src/Windows/Avalonia.Win32.Interoperability/Avalonia.Win32.Interoperability.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/dirs.proj]
  Restored /build/source/src/tools/Avalonia.Designer.HostApp/Avalonia.Designer.HostApp.csproj (in 284 ms).
  Restored /build/source/src/tools/Avalonia.Analyzers/Avalonia.Analyzers.csproj (in 264 ms).
  Restored /build/source/src/Windows/Avalonia.Win32.Automation/Avalonia.Win32.Automation.csproj (in 91 ms).
  Restored /build/source/src/Windows/Avalonia.Win32/Avalonia.Win32.csproj (in 250 ms).
  Failed to restore /build/source/src/Windows/Avalonia.Win32.Interoperability/Avalonia.Win32.Interoperability.csproj (in 204 ms).
  Restored /build/source/src/Markup/Avalonia.Markup/Avalonia.Markup.csproj (in 69 ms).
  Restored /build/source/src/Markup/Avalonia.Markup.Xaml/Avalonia.Markup.Xaml.csproj (in 163 ms).
  Restored /build/source/src/Markup/Avalonia.Markup.Xaml.Loader/Avalonia.Markup.Xaml.Loader.csproj (in 162 ms).
  Restored /build/source/src/Skia/Avalonia.Skia/Avalonia.Skia.csproj (in 323 ms).
  Restored /build/source/src/Linux/Avalonia.LinuxFramebuffer/Avalonia.LinuxFramebuffer.csproj (in 298 ms).
  Restored /build/source/src/Headless/Avalonia.Headless/Avalonia.Headless.csproj (in 220 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.XUnit/Avalonia.Headless.XUnit.csproj (in 312 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.NUnit/Avalonia.Headless.NUnit.csproj (in 177 ms).
  Restored /build/source/src/Browser/Avalonia.Browser/Avalonia.Browser.csproj (in 278 ms).
  Restored /build/source/src/Browser/Avalonia.Browser.Blazor/Avalonia.Browser.Blazor.csproj (in 217 ms).
  Restored /build/source/src/Avalonia.Vulkan/Avalonia.Vulkan.csproj (in 84 ms).
  Restored /build/source/src/Avalonia.X11/Avalonia.X11.csproj (in 290 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.Vnc/Avalonia.Headless.Vnc.csproj (in 1.01 sec).
  Restored /build/source/src/Windows/Avalonia.Direct2D1/Avalonia.Direct2D1.csproj (in 2.03 sec).</pre>

prowlarr
<pre>   at NzbDrone.Core.Update.InstallUpdateService.InstallUpdate(UpdatePackage updatePackage) in ./Prowlarr.Core/Update/InstallUpdateService.cs:line 148
   at NzbDrone.Core.Update.InstallUpdateService.Execute(ApplicationUpdateCommand message) in ./Prowlarr.Core/Update/InstallUpdateService.cs:line 295
Info: --- End: NzbDrone.Core.Test.UpdateTests.UpdateServiceFixture.should_throw_if_script_path_does_not_exist ---

NUnit Adapter 4.2.0.0: Test execution complete
  Passed should_return_with_warning_if_updater_doesnt_exists [14 ms]
  Passed should_return_without_error_or_warnings_when_no_updates_are_available [10 ms]
  Passed should_run_script_if_configured [14 ms]
  Passed should_start_update_client_if_updater_exists [5 ms]
  Passed should_switch_to_branch_specified_in_updatepackage [6 ms]
  Passed should_throw_if_script_is_not_set [12 ms]
  Passed should_throw_if_script_is_null [11 ms]
  Passed should_throw_if_script_path_does_not_exist [12 ms]

Test Run Failed.
Total tests: 494
     Passed: 488
     Failed: 1
    Skipped: 5
 Total time: 1.0093 Minutes</pre>

python312Packages.clr-loader
<pre>/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=623 initial&gt;
file = &lt;_io.BytesIO object at 0xfffff5cc60c0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0xfffff6176ac0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0xffff...
============ 1 failed, 2 passed, 3 skipped, 4 deselected in 23.71s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=625 initial&gt;
file = &lt;_io.BytesIO object at 0xfffff5e5cd10&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0xfffff62db2e0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0xffff...
============ 1 failed, 2 passed, 3 skipped, 4 deselected in 20.92s =============</pre>

roslyn
<pre>/build/source/src/Compilers/Server/VBCSCompiler/AnyCpu/VBCSCompiler.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Failed to restore /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 384 ms).
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 8.0.20) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.9) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Failed to restore /build/source/src/Interactive/csi/csi.csproj (in 537 ms).
  Failed to restore /build/source/src/Compilers/Server/VBCSCompiler/AnyCpu/VBCSCompiler.csproj (in 378 ms).
/build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 8.0.20) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.9) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Restored /build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj (in 672 ms).
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 8.0.20) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.9) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Failed to restore /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 210 ms).
  Failed to restore /build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj (in 336 ms).
  Failed to restore /build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj (in 660 ms).</pre>

roslyn-ls
<pre>/build/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj : error NU1101: Unable to find package runtime.unix.Microsoft.Win32.Primitives. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Restored /build/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 273 ms).
  Restored /build/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 394 ms).
  Restored /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 287 ms).
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package System.Diagnostics.Process. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package System.Diagnostics.TraceSource. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package System.IO.Pipes. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package Microsoft.Win32.Primitives. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package System.Formats.Asn1. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1101: Unable to find package runtime.unix.Microsoft.Win32.Primitives. No packages exist with this id in source(s): /nix/store/rskhax790awqmzjpkqfx0hkby0x6qgdv-dotnet-sdk-10.0.100-rc.1.25451.107/share/dotnet/library-packs, _nix
  Failed to restore /build/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 1.48 sec).
  Restored /build/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 267 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 958 ms).
  Restored /build/source/src/LanguageServer/ExternalAccess/Copilot/Microsoft.CodeAnalysis.LanguageServer.ExternalAccess.Copilot.csproj (in 336 ms).
  Restored /build/source/src/LanguageServer/ExternalAccess/CompilerDeveloperSDK/Microsoft.CodeAnalysis.ExternalAccess.CompilerDeveloperSDK.csproj (in 195 ms).
  Restored /build/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 264 ms).
  Failed to restore /build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 1.07 sec).
  Restored /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 339 ms).
  Restored /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 236 ms).
  Restored /build/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 419 ms).</pre>

rzls
<pre>/build/source/src/Compiler/Microsoft.CodeAnalysis.Razor.Compiler/src/Microsoft.CodeAnalysis.Razor.Compiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 9.0.9) [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Compiler/Microsoft.CodeAnalysis.Razor.Compiler/src/Microsoft.CodeAnalysis.Razor.Compiler.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 9.0.9) [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 9.0.9) [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/Razor/src/rzls/rzls.csproj]
  Restored /build/source/src/Analyzers/Razor.Diagnostics.Analyzers/Razor.Diagnostics.Analyzers.csproj (in 2.56 sec).
/build/source/src/Razor/src/rzls/rzls.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 9.0.9)
/build/source/src/Razor/src/rzls/rzls.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ]
/build/source/src/Razor/src/rzls/rzls.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 9.0.9)
/build/source/src/Razor/src/rzls/rzls.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ]
  Failed to restore /build/source/src/Shared/Microsoft.AspNetCore.Razor.Utilities.Shared/Microsoft.AspNetCore.Razor.Utilities.Shared.csproj (in 2.57 sec).
  Failed to restore /build/source/src/Compiler/Microsoft.CodeAnalysis.Razor.Compiler/src/Microsoft.CodeAnalysis.Razor.Compiler.csproj (in 2.56 sec).
/build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 9.0.9) [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 9.0.9) [/build/source/src/Razor/src/rzls/rzls.csproj]
/build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/src/Razor/src/rzls/rzls.csproj]
  Failed to restore /build/source/src/Razor/src/rzls/rzls.csproj (in 998 ms).
  Failed to restore /build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj (in 4.84 sec).
  Failed to restore /build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj (in 2.04 sec).</pre>
