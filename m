From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Wed, 30 Sep 2026 17:22:26 +0000
Message-ID: <564606.c5916231488@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5916231488
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564606`
Commit: `6f8b0bcbd6e845b6e22875c4448a255dc01c52c9`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 4 packages failed to build:

- renode-bin
- renode-unstable-bin
- tt-smi
- tt-system-tools

  ✅ 284 packages built:

- archisteamfarm
- assetripper
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- alttpr-opentracker
- arcdps-log-manager
- avdump3
- azure-artifacts-credprovider
- avalonia-ilspy
- bicep
- avalonia
- binary-object-scanner
- azure-functions-core-tools
- bicep-lsp
- boogie (dotnetPackages.Boogie)
- bms-to-osu
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- blendfarm
- ciderpress2
- clion
- clps2c-compiler
- crossmacro
- crossmacro-daemon
- crosspatch
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- am2rlauncher
- dafny
- dependency-track
- depotdownloader
- discordchatexporter-cli
- denaro
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- discordchatexporter-desktop
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0_1xx, dotnetCorePackages.sdk_11_0-source)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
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
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- downkyicore
- duplicati
- empire-compiler
- bs-manager
- eddie
- ersatztv
- fable
- famistudio
- fantomas
- eventstore
- fracjson
- formula
- everest
- garnet
- gh-gei
- fsautocomplete
- git-credential-manager
- galaxy-buds-client
- github-runner
- godot3-mono
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-debug-server
- godot3-mono-server
- godot-mono (godotPackages_4.godot-mono, godotPackages.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- grayjay
- grooveauthor
- imewlconverter
- ilspycmd
- inklecate
- immichframe
- hedgemodmanager
- jackett
- interlude
- juniper
- jellyfin
- knossosnet
- kryptor
- kavita
- legendsviewer-next
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- lidarr
- lumafly
- marksman
- jj-pre-push
- min-ed-launcher
- mesen
- mqttmultimeter
- melonloader-installer
- msbuild-structured-log-viewer
- n-m3u8dl-re
- msbuild
- naps2
- nbxplorer
- networkminer
- msgraph-cli
- obj2tiles
- officecli
- netcoredbg
- omnisharp-roslyn
- openra
- olympus-unwrapped
- olympus
- opentabletdriver
- pablodraw
- patchcil
- pbm
- changedetection-io
- osu-lazer
- pinta
- openutau
- ps2patchelf
- ps3-disc-dumper
- pupdate
- pixieditor
- python313Packages.clr-loader
- prowlarr
- python313Packages.pythonnet
- pre-commit
- qbittorrent-cli
- readarr
- recyclarr
- radarr
- python314Packages.pyppeteer-ng
- retrospy
- rider
- rockstarlang
- roslyn
- python313Packages.pyppeteer-ng
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- seq-cli
- scarab
- skeditor
- renode-unstable
- slsk-batchdl
- slskd
- shoko
- source2viewer-cli
- renode
- space-station-14-launcher
- spotlight-downloader
- smtp4dev
- sonarr
- sourcegit
- steam-lancache-prefill
- technitium-dns-server-library
- technitium-dns-server
- tagger
- stelliberty
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.check-output
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- torrentstream
- tone
- ultimate-doom-builder
- tkmm
- tests.dotnet.final-attrs.override-modifies-output
- upgrade-assistant
- undertalemodcli
- vintagestory
- v2rayn
- vrcadvert
- undercut-f1
- tshock
- wasabibackend
- whisparr
- vrcx
- wiseunpacker
- windmill
- yafc-ce
- yarnspinner-console
- vrcvideocacher
- vscode-extensions.ms-azuretools.vscode-bicep
- xivlauncher
