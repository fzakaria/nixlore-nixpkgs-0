From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-collections: 1.7.3 -> 1.7.5
Date: Fri, 06 Nov 2026 04:49:14 +0000
Message-ID: <582528.c6677183004@nixpkgs.nixlore.dev>
In-Reply-To: <582528@nixpkgs.nixlore.dev>
References: <582528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582528#issuecomment-6677183004
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582528`
Commit: `91bda3c9b86898bab83351b778a7dc5697e815b9`

---
### `aarch64-darwin`

  ⏩ 11 packages marked as broken and skipped:

- avalonia
- certdump
- kryptor
- mpc-qt
- pablodraw
- python313Packages.flet-cli
- python313Packages.flet-web
- python314Packages.flet-cli
- python314Packages.flet-web
- python313Packages.flet-desktop
- python314Packages.flet-desktop

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 21 packages failed to build:

- anki
- discordchatexporter-desktop
- famistudio
- flet-client-flutter
- hydrus
- ki-ng
- mnemosyne
- python313Packages.anki-mac-helper
- python313Packages.clr-loader
- python313Packages.mpv
- python314Packages.anki-mac-helper
- python313Packages.pythonnet
- python314Packages.mpv
- switchfin
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.structured-attrs.check-output

  ✅ 295 packages built:

- alt-tab-macos
- _64gram
- ani-cli
- airdrop-cli
- age-plugin-se
- anilibria-winmaclinux
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- autokbisw
- apps2samsung
- ayugram-desktop
- asn1scc
- archisteamfarm
- assetripper
- azure-artifacts-credprovider
- bilibili-tui
- binary-object-scanner
- blendfarm
- bms-to-osu
- bicep
- boogie (dotnetPackages.Boogie)
- avalonia-ilspy
- bicep-lsp
- ciderpress2
- cgtcalc
- container
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- btcpayserver-altcoins
- btcpayserver
- dafny
- cyclonedx-cli
- dark-mode-notify
- cplay-ng
- azure-functions-core-tools
- desktoppr
- curseradio
- depotdownloader
- dmlive
- docfx
- dockutil
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- discordchatexporter-cli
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
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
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
- dependency-track
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dra-cla
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- downkyicore
- empire-compiler
- ethernet-connection-status
- fable
- fantomas
- ff2mpv
- ff2mpv-go
- feishin
- fluux-messenger
- formula
- fracjson
- darwin.linux-builder-vz
- garnet
- gh-gei
- ersatztv
- git-credential-manager
- fsautocomplete
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- duplicati
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- gophertube
- handy
- helion
- github-runner
- imewlconverter
- gtk-pipe-viewer
- inklecate
- invidtui
- ilspycmd
- gonic
- jackett
- jellyfin-desktop
- jellyfin-tui
- jftui
- immichframe
- jj-pre-push
- juniper
- kotatogram-desktop
- knossosnet
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- macism
- marksman
- materialgram
- jellyfin
- lidarr
- mesen
- mpv
- mpv-unwrapped
- msbuild-structured-log-viewer
- mov-cli
- mask
- n-m3u8dl-re
- needle
- nbxplorer
- obj2tiles
- officecli
- netcoredbg
- jellytui
- ostui
- pam-watchid
- patchcil
- omnisharp-roslyn
- msgraph-cli
- pinta
- protoc-gen-swift
- pre-commit
- ps2patchelf
- prowlarr
- python313Packages.anki-audio
- openutau
- python314Packages.anki-audio
- quiver-launcher (quiver-launcher-unwrapped)
- pipe-viewer
- radioboat
- radio-cli
- rectangle
- radarr
- recyclarr
- rockstarlang
- roslyn
- sbom-tool
- sentry-cli
- seq-cli
- roslyn-ls
- rzls
- slsk-batchdl
- msbuild
- sockseek
- somafm-cli
- skeditor
- sourcegit
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- space-rabbit
- spotlight-downloader
- stats
- sonarr
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swiftPackages.stdlib
- swiftPackages.swift-argument-parser
- swiftPackages.swift-asn1
- swiftPackages.swift-build
- swiftPackages.swift-certificates
- swiftPackages.swift-collections
- swiftPackages.swift-corelibs-xctest
- swiftPackages.swift-crypto
- smtp4dev
- swiftPackages.swift-driver
- steam-lancache-prefill
- swiftPackages.swift-foundation
- swiftPackages.swift-llbuild
- swiftPackages.swift-syntax
- swiftPackages.swift-system
- swiftPackages.swift-testing
- swiftPackages.swift-tools-protocols
- swiftPackages.swift-tools-support-core
- swiftPackages.swiftc
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- swiftPackages.swiftly
- swipeaerospace
- termusic
- telegram-desktop
- swiftPackages.swift-docc
- shoko
- ryubing
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.without-fallback
- tomato-c
- tests.dotnet.final-attrs.output-matches-const
- undertalemodcli
- unxip
- upgrade-assistant
- vicinae
- tone
- vrcadvert
- vzvm
- tshock
- torrentstream
- tkmm
- wiseunpacker
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- whisparr (whisparr_2)
- ytui-music
- whisparr_3
- ytfzf
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `aarch64-darwin`

discordchatexporter-desktop
<pre>/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/nuget.JUhCNY/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/b/2sav0gf9d9w7sqyn6hjn5lv2in/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:08.16</pre>

famistudio
<pre>/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/PianoRoll/PianoRoll.cs(536,25): warning CS0169: The field &#x27;PianoRoll.PasteMissingSamplesMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/Sequencer/Sequencer.cs(211,25): warning CS0169: The field &#x27;Sequencer.PasteTitle&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/DropDown.cs(39,33): warning CS0169: The field &#x27;DropDown.SelectValueLabel&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Desktop/MultiPropertyDialog.cs(27,56): warning CS0067: The event &#x27;MultiPropertyDialog.PageCustomActionActivated&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/PropertyPage.cs(50,25): warning CS0169: The field &#x27;PropertyPage.AdvancedPropsTooltip&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/Sequencer/Sequencer.cs(213,25): warning CS0169: The field &#x27;Sequencer.PasteMissingArpeggiosMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/Sequencer/Sequencer.cs(212,25): warning CS0169: The field &#x27;Sequencer.PasteMissingInstrumentsMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/PianoRoll/PianoRoll.cs(533,25): warning CS0169: The field &#x27;PianoRoll.PasteTitle&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/PianoRoll/PianoRoll.cs(534,25): warning CS0169: The field &#x27;PianoRoll.PasteMissingInstrumentsMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/PropertyPage.cs(35,44): warning CS0067: The event &#x27;PropertyPage.LayoutChanged&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/Sequencer/Sequencer.cs(214,25): warning CS0169: The field &#x27;Sequencer.PasteMissingSamplesMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/PropertyPage.cs(49,25): warning CS0169: The field &#x27;PropertyPage.AdvancedPropsLabel&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/PianoRoll/PianoRoll.cs(535,25): warning CS0169: The field &#x27;PianoRoll.PasteMissingArpeggiosMessage&#x27; is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Controls/ProjectExplorer/ProjectExplorer.cs(257,21): warning CS0414: The field &#x27;ProjectExplorer.captureButtonSign&#x27; is assigned but its value is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/Source/App/Common/Dialogs/PasteConflictDialog.cs(20,21): warning CS0414: The field &#x27;PasteConflictDialog.patternMissingIndex&#x27; is assigned but its value is never used [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
/nix/store/ps5rzzf42xjvwcd8mns7928vmpgva6k3-dotnet-sdk-8.0.427/share/dotnet/sdk/8.0.427/Microsoft.Common.CurrentVersion.targets(5386,5): error MSB3030: Could not copy the file &quot;App.config&quot; because it was not found. [/nix/var/nix/b/291n9a7mlrqp8avdl5igplbrh6/source/FamiStudio/FamiStudio.Mac.csproj]
    23 Warning(s)
    1 Error(s)

Time Elapsed 00:00:07.97</pre>

flet-client-flutter
<pre>[  +23 ms] Exit code 1 from: /usr/bin/arch -arm64 xcrun xcodebuild -version
[        ] error: tool &#x27;xcodebuild&#x27; not found
[        ] Xcode not found. Run &#x27;flutter doctor&#x27; for more information.
[        ] executing: /usr/bin/arch -arm64 xcrun xcodebuild -version
[  +23 ms] Exit code 1 from: /usr/bin/arch -arm64 xcrun xcodebuild -version
[        ] error: tool &#x27;xcodebuild&#x27; not found
[   +9 ms] executing: sw_vers -productName
[ +265 ms] A crash report has been written to /nix/var/nix/b/3psc6fmwa6jz88rn21n0mvbja8/source/client/flutter_01.log
[        ] This crash may already be reported. Check GitHub for similar crashes.
[        ] https://github.com/flutter/flutter/issues?q=is%3Aissue+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++Command%3A+sw_vers+

[        ] To report your crash to the Flutter team, first read the guide to filing a bug.
[        ] https://flutter.dev/to/report-bugs

[        ] Create a new GitHub issue by pasting this link into your browser and completing the issue template. Thank you!
[   +7 ms] https://github.com/flutter/flutter/issues/new?title=%5Btool_crash%5D+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.+Command%3A+sw_vers%2C+OS+error+code%3A+0&amp;body=%23%23+Command%0A%60%60%60sh%0Aflutter+build+linux+-v+--split-debug-info%3D%2Fnix%2Fstore%2Frzg3bgv2jh611h4kwp64i21fbnrbr2f2-flet-client-flutter-0.80.0-debug+--release%0A%60%60%60%0A%0A%23%23+Steps+to+Reproduce%0A1.+...%0A2.+...%0A3.+...%0A%0A%23%23+Logs%0AProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.+Command%3A+sw_vers%2C+OS+error+code%3A+0%0A%60%60%60console%0A%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A%236++++++_DefaultUsage.initialize+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fusage.dart%3A186%3A93%29%0A%237++++++new+Usage+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fusage.dart%3A20%3A23%29%0A%238++++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A315%3A20%29%0A%239++++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A108%3A42%29%0A%2310+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3A_compact_hash%3A675%3A23%29%0A%2311+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A95%3A20%29%0A%2312+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A125%3A32%29%0A%2313+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A123%3A23%29%0A%2314+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A123%3A23%29%0A%2315+++++flutterUsage+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A76%3A35%29%0A%2316+++++new+CommandResultEvent+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fevents.dart%3A181%3A35%29%0A%2317+++++FlutterCommand._sendPostUsage+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command.dart%3A1786%3A5%29%0A%2318+++++FlutterCommand.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command.dart%3A1569%3A13%29%0A%3Casynchronous+suspension%3E%0A%2319+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A154%3A19%29%0A%3Casynchronous+suspension%3E%0A%2320+++++CommandRunner.runCommand+%28package%3Aargs%2Fcommand_runner.dart%3A212%3A13%29%0A%3Casynchronous+suspension%3E%0A%2321+++++FlutterCommandRunner.runCommand.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command_runner.dart%3A482%3A9%29%0A%60%60%60%0A%60%60%60console%0A%1B%5B31m%5B%E2%98%A0%5D%1B%5B39m+Flutter+%28the+doctor+check+crashed%29%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Due+to+an+error%2C+the+doctor+check+did+not+complete.+If+the+error+message+below+is+not+helpful%2C+please+let+us+know+about+this+issue+at+https%3A%2F%2Fgithub.com%2Fflutter%2Fflutter%2Fissues.%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++++++++Command%3A+sw_vers+%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A++++++%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A++++++%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A++++++%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A++++++%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A++++++%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A++++++%236++++++FlutterValidator.validateImpl+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A617%3A31%29%0A++++++%237++++++DoctorValidator.validate+%28package%3Aflutter_tools%2Fsrc%2Fdoctor_validator.dart%3A58%3A43%29%0A++++++%238++++++Doctor.startValidatorTasks.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A202%3A72%29%0A++++++%239++++++asyncGuard.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fasync_guard.dart%3A108%3A32%29%0A++++++%2310+++++_rootRun+%28dart%3Aasync%2Fzone.dart%3A1525%3A13%29%0A++++++%2311+++++_CustomZone.run+%28dart%3Aasync%2Fzone.dart%3A1422%3A19%29%0A++++++%2312+++++_runZoned+%28dart%3Aasync%2Fzone.dart%3A2034%3A6%29%0A++++++%2313+++++runZonedGuarded+%28dart%3Aasync%2Fzone.dart%3A2020%3A12%29%0A++++++%2314+++++asyncGuard+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fasync_guard.dart%3A106%3A3%29%0A++++++%2315+++++Doctor.startValidatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A192%3A9%29%0A++++++%2316+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A798%3A60%29%0A++++++%2317+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A++++++%2318+++++DoctorText._runDiagnosis+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A803%3A32%29%0A++++++%2319+++++DoctorText.text+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A794%3A36%29%0A++++++%2320+++++DoctorText.text+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A++++++%2321+++++_createLocalCrashReport+%28package%3Aflutter_tools%2Frunner.dart%3A326%3A51%29%0A++++++%2322+++++_handleToolErrorImpl+%28package%3Aflutter_tools%2Frunner.dart%3A287%3A31%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2323+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A154%3A19%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2324+++++main+%28package%3Aflutter_tools%2Fexecutable.dart%3A103%3A3%29%0A++++++%3Casynchronous+suspension%3E%0A%0A%0A%1B%5B31m%5B%E2%9C%97%5D%1B%5B39m+Android+toolchain+-+develop+for+Android+devices+%5B91ms%5D%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Unable+to+locate+Android+SDK.%0A++++++Install+Android+Studio+from%3A+https%3A%2F%2Fdeveloper.android.com%2Fstudio%2Findex.html%0A++++++On+first+launch+it+will+assist+you+in+installing+the+Android+SDK+components.%0A++++++%28or+visit+https%3A%2F%2Fflutter.dev%2Fto%2Fmacos-android-setup+for+detailed+instructions%29.%0A++++++If+the+Android+SDK+has+been+installed+to+a+custom+location%2C+please+use%0A++++++%60flutter+config+--android-sdk%60+to+update+to+that+location.%0A%0A%0A%1B%5B31m%5B%E2%9C%97%5D%1B%5B39m+Xcode+-+develop+for+iOS+and+macOS+%5B101ms%5D%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Xcode+installation+is+incomplete%3B+a+full+installation+is+necessary+for+iOS+and+macOS+development.%0A++++++Download+at%3A+https%3A%2F%2Fdeveloper.apple.com%2Fxcode%2F%0A++++++Or+install+Xcode+via+the+App+Store.%0A++++++Once+installed%2C+run%3A%0A++++++++sudo+xcode-select+--switch+%2FApplications%2FXcode.app%2FContents%2FDeveloper%0A++++++++sudo+xcodebuild+-runFirstLaunch%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+CocoaPods+not+installed.%0A++++++++CocoaPods+is+a+package+manager+for+iOS+or+macOS+platform+code.%0A++++++++Without+CocoaPods%2C+plugins+will+not+work+on+iOS+or+macOS.%0A++++++++For+more+info%2C+see+https%3A%2F%2Fflutter.dev%2Fto%2Fplatform-plugins%0A++++++For+installation+instructions%2C+see+https%3A%2F%2Fguides.cocoapods.org%2Fusing%2Fgetting-started.html%23installation%0A%0A%1B%5B31m%5B%E2%9C%97%5D%1B%5B39m+Chrome+-+develop+for+the+web+%28Cannot+find+Chrome+executable+at+%2FApplications%2FGoogle+Chrome.app%2FContents%2FMacOS%2FGoogle+Chrome%29+%5B53ms%5D%0A++++%1B%5B33m%21%1B%5B39m+Cannot+find+Chrome.+Try+setting+CHROME_EXECUTABLE+to+a+Chrome+executable.%0A%0A%1B%5B31m%5B%E2%98%A0%5D%1B%5B39m+Connected+device+%28the+doctor+check+crashed%29%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Due+to+an+error%2C+the+doctor+check+did+not+complete.+If+the+error+message+below+is+not+helpful%2C+please+let+us+know+about+this+issue+at+https%3A%2F%2Fgithub.com%2Fflutter%2Fflutter%2Fissues.%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++++++++Command%3A+sw_vers+%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A++++++%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A++++++%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A++++++%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A++++++%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A++++++%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A++++++%236++++++DesktopDevice.sdkNameAndVersion+%28package%3Aflutter_tools%2Fsrc%2Fdesktop_device.dart%3A83%3A71%29%0A++++++%237++++++Device.descriptions+%28package%3Aflutter_tools%2Fsrc%2Fdevice.dart%3A828%3A25%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%238++++++DeviceValidator.validateImpl+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A748%3A28%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%239++++++DoctorValidator.validate+%28package%3Aflutter_tools%2Fsrc%2Fdoctor_validator.dart%3A58%3A37%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2310+++++Future.any.onValue+%28dart%3Aasync%2Ffuture.dart%3A637%3A5%29%0A++++++%3Casynchronous+suspension%3E%0A%0A%0A%1B%5B32m%5B%E2%9C%93%5D%1B%5B39m+Network+resources+%5B271ms%5D%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+All+expected+network+resources+are+available.%0A%0A%1B%5B33m%21%1B%5B39m+Doctor+found+issues+in+5+categories.%0A%0A%60%60%60%0A%0A%23%23+Flutter+Application+Metadata%0A%2A%2AType%2A%2A%3A+app%0A%2A%2AVersion%2A%2A%3A+1.0.0%2B1%0A%2A%2AMaterial%2A%2A%3A+true%0A%2A%2AAndroid+X%2A%2A%3A+false%0A%2A%2AModule%2A%2A%3A+false%0A%2A%2APlugin%2A%2A%3A+false%0A%2A%2AAndroid+package%2A%2A%3A+null%0A%2A%2AiOS+bundle+identifier%2A%2A%3A+null%0A%2A%2ACreation+channel%2A%2A%3A+stable%0A%2A%2ACreation+framework+version%2A%2A%3A+6fba2447e95c451518584c35e25f5433f14d888c%0A%23%23%23+Plugins%0Amsbd0l6i8p3wp9dn6k78r02av0ii4qin-pub-audioplayers_darwin-6.3.0%0Aiwplvlcgqqvf6qrxd7aqj3q6frjns35k-pub-battery_plus-7.0.0%0Aiikpf25b4knlq3gs7wn7pbdhjpkf2lrk-pub-connectivity_plus-7.0.0%0Ala6frk9zfc5i99scbypm0rwzj12h4wdw-pub-device_info_plus-12.3.0%0Ay8fridmpaiflfv1dmb7bhi1yiviq7qqz-file_picker-10.3.7%0Afsb69yb4gdi80ii529dm2bdfxhmc1s3x-pub-geolocator_apple-2.3.13%0Ayzfp3xg4hc2d7nhg52bbavwga28jzfr6-pub-google_mobile_ads-6.0.0%0Ayzsbwin9ihy7r80c37szcpbs68n3awlp-flutter-sdk-integration_test%0Avnfisa57v59l8mrym35mcik78qzs3bfz-pub-media_kit_libs_ios_video-1.1.4%0Amn2w6jb522bdxm75897d0wjnp44pavbz-pub-media_kit_video-2.0.1%0A5lpq20p5vsjvplgmsimy6h5rk9kdqn5d-pub-package_info_plus-9.0.0%0A8jygazsvx9kz9shx7b86052dkpik86mw-pub-path_provider_foundation-2.5.1%0Ajn7xq2hhiskjb4bppjs900ph5204vv9w-pub-permission_handler_apple-9.4.7%0A888j6i2cf74y018xsd6wlq91i83hx9vv-pub-record_ios-1.1.5%0Arl0nmqkjiwfdr3gm3xsjv0yf0z48bm0z-pub-rive_common-0.4.15%0Afx097zw9sjclrj196jr6fgj916vwch6i-pub-screen_brightness_ios-2.1.2%0Axqydjcvdhwv936if3p45ca738i7bsg5c-pub-sensors_plus-7.0.0%0Acqgy3ixkfdfysyq2vmyabkfks5c6aj2i-pub-share_plus-12.0.1%0Aihyyjlz9f0cwsnimrxmr991j134vl1yg-pub-shared_preferences_foundation-2.5.6%0Al6ya0k3v24ysgw97xg31s5fwa54lyaz9-pub-torch_light-1.1.0%0Ac971slpxxccj0a5dm7gkvszs54whnpbv-pub-url_launcher_ios-6.3.6%0Alnsq1ddwqndkfl94xkd50jxj42277gbv-pub-wakelock_plus-1.4.0%0Am9ym9vlqir14ks74glxpx6xmz9hc1f3p-pub-webview_flutter_wkwebview-3.23.4%0Aydpjjdhahh9955x4ckqbl4lfr8z57wbv-pub-audioplayers_android-5.2.1%0Axl20qpy81v9yc8zb9c6wvb52dny051aj-pub-flutter_plugin_android_lifecycle-2.0.33%0A6n7aw2ss4klfg337jzx8q4dg6kx9gsx7-pub-geolocator_android-5.0.2%0A9ck4mi57kjngkfrjrg12sll3ggdwvpa5-pub-media_kit_libs_android_video-1.3.8%0Aqnchhrblvzjnjijlf5qpk6x80jc0z5sq-pub-path_provider_android-2.2.22%0Ap7brxfmhh70nxsqi3709qk4rx6a26903-pub-permission_handler_android-13.0.1%0A24fwqc9id60p6y5lf608m93njk1krpmr-pub-record_android-1.4.5%0A9wcdxbqh3l94biz2dc3kj33705xk5ff9-pub-screen_brightness_android-2.1.3%0A1r7gxzafjdg5wlwq3ji4i65fk4pv97vk-pub-shared_preferences_android-2.4.17%0A4zg1dczh9adbhw030nbrpzvqicz6wvdh-pub-url_launcher_android-6.3.28%0Az5ghp35s8rzg9c3277j5xlc0c6safxzi-pub-webview_flutter_android-4.10.9%0Af07l607hgv2in94bdh59f1dpy8h6wpx8-pub-media_kit_libs_macos_video-1.1.4%0Ahhz5553qhznsxhasmf15j0zp5qj213zx-pub-record_macos-1.1.2%0A9sjb6kscasx89z54xzcc9fh3z6gyx3f6-pub-screen_brightness_macos-2.1.1%0Ar2s052y97kdch5i8yxi5kazcwh8k3aqw-pub-screen_retriever_macos-0.2.0%0Anvxv3c7zc69141gl6lxzzs0bq7wfnc4z-pub-url_launcher_macos-3.2.5%0A1x3072467axpq1d7qdd7wc6sif3h0nnz-pub-window_manager-0.5.1%0A4ijfwy36bk5sz9m9kjry2h387yc43znb-pub-window_to_front-0.0.3%0A02f80arimi95igmzl3hn33rb8xdv8q0h-pub-audioplayers_linux-4.2.1%0Aa9xj7yghfkd35d1b3asw3dkw72j6zbap-pub-geolocator_linux-0.2.3%0Azc2qxl52nnc09xm32dvlqx28npsq02wp-media_kit_libs_linux-1.2.1%0A76s4j3j65gjmwbgkpvj4m71wmb82y1hl-pub-path_provider_linux-2.2.1%0Ag7xrycllg0nskk5gqly9yfgsrk9iz2id-pub-record_linux-1.2.1%0Abknc9zxzl0vdmbkimnln7s34yk19r7cv-pub-screen_retriever_linux-0.2.0%0Asb1cf79wahk04h6fic90amkxjhdyi9az-pub-shared_preferences_linux-2.4.1%0Awd5i0fan4ipa33l3zkmhhhrngpn24w3y-pub-url_launcher_linux-3.2.2%0Amzh78bnzj20gsi58v9p1fpp5qddcl676-pub-audioplayers_windows-4.2.1%0Aha5am9lnyvpivbl003c210d4lzwfqgwf-pub-geolocator_windows-0.2.5%0A2bjk1gm056adfqy8nq0i0858p6mamfl0-pub-media_kit_libs_windows_video-1.0.11%0A34vf4j3fp4fdjb17f9nwvsppzr1w0ily-pub-path_provider_windows-2.3.0%0A972h750pdby8yz7gbjfjssl2kshlz260-pub-permission_handler_windows-0.2.1%0Arjvizs5jgyjfk6xngm06ppqkfzsilpyq-pub-record_windows-1.0.7%0Awmzsryp6lbcymc7gybfwnjvcqj650bvf-pub-screen_brightness_windows-2.1.0%0Adycpx4z6fn9ky8p8877r4ryi7d5qn3m3-pub-screen_retriever_windows-0.2.0%0A6nah7qsi25qpbyjxzn1ka8b1ksv92cba-pub-shared_preferences_windows-2.4.1%0A0j6mmlckssrx5kvqr0632v8mjfw7aswq-pub-url_launcher_windows-3.1.5%0Argymlsvfclrcfjvvqa7h1zlb9apd319x-pub-audioplayers_web-5.1.1%0Ahni8spzr4dd2i0xkc68rwhf6fw7carp5-pub-geolocator_web-4.1.3%0Az0vfq56qy6r85vq530rh0925hhlzgrbn-pub-permission_handler_html-0.1.3%2B5%0Afl8qpxzigx5d2hb6h0ijixr5kzmv834r-pub-record_web-1.2.2%0Ajlpbzj8qd5vpfsbzqsp22z5c86kssx9z-pub-shared_preferences_web-2.4.3%0A3nwlazlwx1wvbzijq1pq1mz77li42wz6-pub-url_launcher_web-2.4.1%0A0d8p1c3f9dmzr0x3wrwfgkrf93qybmnh-pub-webview_flutter_web-0.2.3%2B4%0A%0A&amp;labels=tool%2Csevere%3A+crash

[        ] Running 2 shutdown hooks
[        ] Shutdown hooks complete
[        ] exiting with code 1</pre>

python313Packages.anki-mac-helper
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
Sourcing pyproject-version-patch-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yakn2ycds0klkjgv2ln7kf0vmsh6xiyw-source
source root is source/qt/mac
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/qt/mac/theme.swift&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing pyprojectVersionPatchPhase
The version in pyproject.toml already matches the derivation&#x27;s version. Remove pyprojectVersionPatchHook.</pre>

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

python313Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================== 40 failed, 4 passed, 3 deselected in 5.61s ==================</pre>

python314Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================== 40 failed, 4 passed, 3 deselected in 4.37s ==================</pre>

switchfin
<pre>[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
1 warning generated.
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
/nix/var/nix/b/6bppc9cqmynk1iwxa2gw7yqvi9/source/app/src/view/video_view.cpp:881:49: warning: lambda capture &#x27;this&#x27; is not used [-Wunused-lambda-capture]
  881 |     this-&gt;btnVideoChapter-&gt;registerClickAction([this, chaps](brls::View* view) {
      |                                                 ^~~~~
1 warning generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1268: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:236: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

tests.dotnet.final-attrs.override-has-no-effect
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/4lx5dz66xs4qc7l977bvl8idam71d8yb-dotnet-final-attrs-test-override-const-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/4lx5dz66xs4qc7l977bvl8idam71d8yb-dotnet-final-attrs-test-override-const-output</pre>

tests.dotnet.final-attrs.check-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/n3j2b973lbd15fqbgqkfl53h5myhqzpg-dotnet-final-attrs-test-rec-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/n3j2b973lbd15fqbgqkfl53h5myhqzpg-dotnet-final-attrs-test-rec-output</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/7vy3n4h7c4af29hsywwy91cci31rx8ll-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/7vy3n4h7c4af29hsywwy91cci31rx8ll-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/sl2c50apwq87vjpgc6s7pjzk3bsm9hcf-use-dotnet-from-env-fallback-test
+++ /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
-: unexpected, at /nix/store/sl2c50apwq87vjpgc6s7pjzk3bsm9hcf-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/cg1jblsa59794ifqyd86vpd1fwdz4ckp-use-dotnet-from-env-root-test
+++ /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
-: unexpected, at /nix/store/cg1jblsa59794ifqyd86vpd1fwdz4ckp-use-dotnet-from-env-root-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/d4lffnqp2c6akdddgviyql75bq63j8rb-use-dotnet-from-env-path-test
+++ /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/bgk8m1wrvrsxinbwfaaw80pvj1kyn4nn-dotnet-version.txt
-: unexpected, at /nix/store/d4lffnqp2c6akdddgviyql75bq63j8rb-use-dotnet-from-env-path-test</pre>

tests.dotnet.structured-attrs.check-output
<pre>Checking:
buildDotnetModule sets AssemblyCopyrightAttribute with structured attributes
--- /nix/store/3k7kb3xxl7gzp89wsc0bkjjnlga87jdx-dotnet-structured-attrs-test
+++ /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
-: unexpected, at /nix/store/3k7kb3xxl7gzp89wsc0bkjjnlga87jdx-dotnet-structured-attrs-test</pre>
