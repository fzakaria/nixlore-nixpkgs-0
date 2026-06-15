From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] dotnet: june 2026 releases
Date: Mon, 15 Jun 2026 21:10:45 +0000
Message-ID: <532057.c4712473078@nixpkgs.nixlore.dev>
In-Reply-To: <532057@nixpkgs.nixlore.dev>
References: <532057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532057#issuecomment-4712473078
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532057`
Commit: `7c51834ff1e0874496e0c7d116ffe85a1c8a72b2`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- renode
- renode-unstable

  :x: 244 packages failed to build:

- alttpr-opentracker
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
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore.man)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_11.man (dotnetCorePackages.aspnetcore_11_0.man, dotnetCorePackages.dotnet_11.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_3xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10_0_3xx.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_11.man (dotnetCorePackages.dotnet_11.runtime.man, dotnetCorePackages.runtime_11_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_3xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_3xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10_0_3xx.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_3xx.man)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_11.man (dotnetCorePackages.dotnet_11.sdk.man, dotnetCorePackages.sdk_11_0-source.man, dotnetCorePackages.sdk_11_0.man, dotnetCorePackages.sdk_11_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.aspnetcore.man
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.dotnet_10.runtime.man
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.sdk_10_0_1xx.man (dotnetCorePackages.dotnet_10.sdk.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_10_0_3xx.vmr
- dotnetCorePackages.dotnet_10_0_3xx.vmr.debug
- dotnetCorePackages.dotnet_10_0_3xx.vmr.man
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_11.vmr.debug
- dotnetCorePackages.dotnet_11.vmr.man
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
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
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
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_6-mono.debug (godotPackages_4_6.godot-mono.debug)
- godot_4_6-mono.man (godotPackages_4_6.godot-mono.man)
- grayjay
- hedgemodmanager
- ilspycmd
- imewlconverter
- inklecate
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
- obj2tiles
- olympus
- olympus-unwrapped
- omnisharp-roslyn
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
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python312Packages.pyppeteer-ng
- python312Packages.pyppeteer-ng.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode-bin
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
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- source2viewer-cli
- sourcegit
- space-station-14-launcher
- spotlight-downloader
- steam-lancache-prefill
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
- tt-smi
- tt-smi.dist
- tt-system-tools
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
- xivlauncher
- yafc-ce

  :white_check_mark: 16 packages built:

- bililiverecorder
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_3xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
