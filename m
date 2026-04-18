From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Sat, 18 Apr 2026 01:49:56 +0000
Message-ID: <504538.c4272348782@nixpkgs.nixlore.dev>
In-Reply-To: <504538@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#issuecomment-4272348782
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504538`
Commit: `bf92b1316a1b9e9db0b38836ce838f83da563a06`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tt-smi
- tt-smi.dist
- tt-system-tools
- xivlauncher

  :white_check_mark: 357 packages built:

- alttpr-opentracker
- arcdps-log-manager
- archisteamfarm
- assetripper
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia
- avalonia-ilspy
- avdump3
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- changedetection-io
- changedetection-io.dist
- ciderpress2
- clps2c-compiler
- crossmacro
- crossmacro-daemon
- crosspatch
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- discordchatexporter-desktop
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_2xx.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10_0_2xx.aspnetcore.man)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_11.man (dotnetCorePackages.aspnetcore_11_0.man, dotnetCorePackages.dotnet_11.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_2xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10_0_2xx.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_11.man (dotnetCorePackages.dotnet_11.runtime.man, dotnetCorePackages.runtime_11_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_2xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_2xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10_0_2xx.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_2xx.man)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_11.man (dotnetCorePackages.dotnet_11.sdk.man, dotnetCorePackages.sdk_11_0-source.man, dotnetCorePackages.sdk_11_0.man, dotnetCorePackages.sdk_11_0_1xx.man)
- dotnet-sdk_6 (dotnetCorePackages.sdk_6_0-bin, dotnetCorePackages.sdk_6_0_4xx-bin)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0-bin, dotnetCorePackages.sdk_7_0_4xx-bin)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.aspnetcore.man
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.dotnet_10.runtime.man
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.sdk_10_0_1xx.man (dotnetCorePackages.dotnet_10.sdk.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.vmr
- dotnetCorePackages.dotnet_10_0_2xx.vmr.debug
- dotnetCorePackages.dotnet_10_0_2xx.vmr.man
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_11.vmr.debug
- dotnetCorePackages.dotnet_11.vmr.man
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.debug
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.debug
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.nugetPackageHook
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_2xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- duplicati
- eddie
- empire-compiler
- ersatztv
- eventstore
- everest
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
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_6.godot-mono.debug, godot_4-mono.debug, godot_4_6-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_6.godot-mono.man, godot_4-mono.man, godot_4_6-mono.man)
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
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_5-mono.debug (godotPackages_4_5.godot-mono.debug)
- godot_4_5-mono.man (godotPackages_4_5.godot-mono.man)
- grayjay
- grooveauthor
- hedgemodmanager
- ilspycmd
- imewlconverter
- immichframe
- inklecate
- interlude
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- jj-pre-push
- jj-pre-push.dist
- juniper
- kavita
- knossosnet
- kryptor
- libation
- liborbispkg-pkgtool
- lidarr
- luarenamer
- lubelogger
- lumafly
- marksman
- mesen
- midisheetmusic
- min-ed-launcher
- mqttmultimeter
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- obj2tiles
- olympus
- olympus-unwrapped
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- patchcil
- pbm
- pinta
- pixieditor
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode
- renode-bin
- renode-unstable
- renode-unstable-bin
- retrospy
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- scarab
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- sourcegit
- space-station-14-launcher
- spotlight-downloader
- steam-lancache-prefill
- tagger
- technitium-dns-server
- technitium-dns-server-library
- tests.dotnet.cross-target.sdk_10_0
- tests.dotnet.cross-target.sdk_8_0
- tests.dotnet.cross-target.sdk_9_0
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
- ultimate-doom-builder
- undercut-f1
- upgrade-assistant
- v2rayn
- vintagestory
- vrcadvert
- vrcx
- vscode-extensions.ms-azuretools.vscode-bicep
- wasabibackend
- wheelwizard
- whisparr
- windmill
- wiseunpacker
- yafc-ce

---

Error logs: `x86_64-linux`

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
removing build/bdist.linux-x86_64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.6.0</pre>

xivlauncher
<pre>/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 9.0.15) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 9.0.15) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 9.0.15) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 9.0.15) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
  Restored /build/source/src/XIVLauncher.VersionGenerator/XIVLauncher.VersionGenerator.csproj (in 186 ms).
  Restored /build/source/src/XIVLauncher.Common.Unix/XIVLauncher.Common.Unix.csproj (in 186 ms).
  Restored /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj (in 191 ms).
  Failed to restore /build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Aria/XIVLauncher.Aria.csproj (in 186 ms).
  Failed to restore /build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common/XIVLauncher.Common.csproj (in 186 ms).
  Failed to restore /build/source/lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj (in 187 ms).</pre>
