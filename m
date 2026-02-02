From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Mon, 02 Feb 2026 21:10:32 +0000
Message-ID: <484614.c3837450769@nixpkgs.nixlore.dev>
In-Reply-To: <484614@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#issuecomment-3837450769
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures don't seem to be related to the package update

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484614`
Commit: `80e2957edafa6a2e0d3c0f9449917ec80d07f36d`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_29

  :x: 13 packages failed to build:

- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python314Packages.flet-cli
- python314Packages.flet-cli.dist
- python314Packages.flet-desktop
- python314Packages.flet-desktop.dist
- python314Packages.flet-web
- python314Packages.flet-web.dist
- redisinsight

  :white_check_mark: 180 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- badgemagic-app
- badgemagic-app.debug
- badgemagic-app.pubcache
- bitwarden-desktop
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- cosmic-settings-daemon
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- feishin
- finamp
- finamp.debug
- finamp.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- fladder
- fladder.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache
- flutter
- flutter329
- flutter332
- flutter335
- flutter341
- flutterPackages-source.beta
- flutterPackages-source.stable
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- gopeed
- gopeed.debug
- gopeed.pubcache
- homer
- hover
- hyprpanel
- interstellar
- interstellar.debug
- interstellar.pubcache
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jekyll
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jsonnet
- jsonnet.doc
- kazumi
- kazumi.debug
- kazumi.pubcache
- libretrack
- libretrack.debug
- libretrack.pubcache
- localsend
- localsend.debug
- localsend.pubcache
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- mealie
- mealie.dist
- melos
- melos.pubcache
- mhabit
- mhabit.debug
- mhabit.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- nixpkgs-manual
- oneanime
- oneanime.debug
- oneanime.pubcache
- onyx
- onyx.debug
- onyx.pubcache
- pied
- pied.debug
- pied.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- plant-it-frontend
- plant-it-frontend.pubcache
- plezy
- plezy.debug
- plezy.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- quarto
- quartoMinimal
- quickgui
- quickgui.debug
- quickgui.pubcache
- r2modman
- recon
- recon.debug
- recon.pubcache
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- shopware-cli
- sideswap
- sideswap.debug
- sideswap.pubcache
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache
- tuliprox
- unsure
- unsure.pubcache
- vaultwarden-webvault
- venera
- venera.debug
- venera.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache
- windsend
- windsend.debug
- windsend.pubcache
- wox
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache
