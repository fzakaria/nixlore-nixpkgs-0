From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Mon, 19 Oct 2026 07:25:08 +0000
Message-ID: <498033.c6261969255@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-6261969255
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 498033`
Commit: [`714120af6d09680926daad21d525328f1bc0128f`](https://github.com/NixOS/nixpkgs/commit/714120af6d09680926daad21d525328f1bc0128f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/714120af6d09680926daad21d525328f1bc0128f..pull/498033/head))
Merge: [`93977c9cf762cdc7d1abeb64d89039eb7d58592a`](https://github.com/NixOS/nixpkgs/commit/93977c9cf762cdc7d1abeb64d89039eb7d58592a)

Triggered by @JamieMagee (1358764)
Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/39192506850/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps
:x: 11 packages failed to build:

- bicep-lsp
- dotnet-repl
- eventstore
- eddie
- msbuild
- networkminer
- nixpkgs-manual
- roslyn
- qbittorrent-cli
- spotlight-downloader
- ultimate-doom-builder
:white_check_mark: 118 packages built:

- arcdps-log-manager
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- alttpr-opentracker
- avalonia-ilspy
- azure-artifacts-credprovider
- bililiverecorder
- binary-object-scanner
- avalonia
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- blendfarm
- celeste64
- certdump
- ciderpress2
- clps2c-compiler
- crosspatch
- csharpier
- csharprepl
- dafny
- bs-manager
- depotdownloader
- docfx
- dotnet-ef
- dotnet-outdated
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- denaro
- famistudio
- fantomas
- everest
- fracjson
- formula
- gh-gei
- git-credential-manager
- am2rlauncher
- fsautocomplete
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono
- godot3-mono-server
- hedgemodmanager
- github-runner
- imewlconverter
- grayjay
- inklecate
- ilspycmd
- immichframe
- juniper
- knossosnet
- kryptor
- liborbispkg-pkgtool
- jackett
- interlude
- luarenamer
- melonloader-installer
- lidarr
- min-ed-launcher
- mesen
- lumafly
- mqttmultimeter
- msbuild-structured-log-viewer
- msgraph-cli
- obj2tiles
- nexusmods-app-unfree
- nexusmods-app
- olympus-unwrapped
- olympus
- openra
- opentabletdriver
- pablodraw
- patchcil
- pbm
- openutau
- pinta
- omnisharp-roslyn
- ps2patchelf
- pupdate
- prowlarr
- pixieditor
- retrospy
- radarr
- ryubing
- sbom-tool
- seq-cli
- rzls
- skeditor
- scarab
- smtp4dev
- steam-lancache-prefill
- shoko
- sonarr
- tests.dotnet.final-attrs.output-matches-const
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
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.check-output
- torrentstream
- tshock
- upgrade-assistant
- tkmm
- vrcadvert
- wiseunpacker
- yarnspinner-console
- tone
- windmill
