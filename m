From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] electron_{41,42,43,44}: updates
Date: Mon, 21 Sep 2026 17:44:20 +0000
Message-ID: <563238.c5764919190@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238#issuecomment-5764919190
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563238`
Commit: `a150bdcfa440a0bbb1b7a40eaee2f0a8b61182c7`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- electron_41
- electron_41-bin
- inav-configurator
- jitsi-meet-electron
- koodo-reader
- openscreen
- redisinsight
- rstudio
- rstudioWrapper
- solidtime-desktop

  :x: 4 packages failed to build:

- ddm
- electron_44-bin
- gomuks-desktop
- silverfort-client

  :white_check_mark: 157 packages built:

- actual-client
- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- appium-inspector
- awakened-poe-trade
- bilibili
- bitfocus-companion
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breaktimer
- breitbandmessung
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- deltachat-desktop
- dopamine
- drawio
- drawio-headless
- electron (electron_43)
- electron-bin (electron_43-bin)
- electron-chromedriver (electron-chromedriver_43)
- electron-chromedriver_41
- electron-chromedriver_42
- electron-chromedriver_44
- electron-fiddle
- electron_42
- electron_42-bin
- electron_44
- element-desktop
- ente-desktop
- equibop
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- filen-desktop
- flaci
- folia-major
- folo
- frama-c-gui
- freetube
- gdlauncher-carbon
- github-desktop
- gitify
- goofcord
- google-chat-linux
- goose-desktop
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- iptvnator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivpn-ui
- joplin-desktop
- kando
- knockoutcitylauncher
- kopia-ui
- kuro
- legcord
- losslesscut
- lx-music-desktop
- mailspring
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- mullvad-vpn
- musicfree-desktop
- netron
- nix-tour
- notion-electron
- obsidian
- opencode-desktop
- openfortivpn-webview
- pandoc-drawio-filter
- pear-desktop
- penpot-desktop
- picgo
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- pvzge
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- r2modman
- raindrop
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- session-desktop
- sharedown
- shiru
- shogihome
- sieve-editor-gui
- signal-desktop
- siyuan
- slacky
- slimevr
- sparkle
- splayer-next
- standardnotes
- stoat-desktop
- stretchly
- super-productivity
- sylk
- t3code
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- trilium-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- vikunja-desktop
- voicevox
- vrcx
- waypaper-engine
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- winboat
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zennotes-desktop
- zepp-simulator
- zulip

---

electron_44-bin
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/chrome_crashpad_handler
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/chrome-sandbox
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/libvulkan.so.1
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/libvk_swiftshader.so
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/electron
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec/electron/libffmpeg.so
shrinking /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/bin/electron
checking for references to /build/ in /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2...
patching script interpreter paths in /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2
stripping (with command strip and flags -S -p) in /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/libexec /nix/store/4i26pl9p292g3dzv23f84v8qbjrksd72-electron-44.4.2/bin
patchelf: missing filename</pre>
