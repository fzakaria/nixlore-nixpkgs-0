From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Fri, 31 Oct 2025 00:18:37 +0000
Message-ID: <457006.c3470781374@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#issuecomment-3470781374
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457006`
Commit: [`579e7cc779a0cc2b25dad032c1a826fb785109d1`](https://github.com/NixOS/nixpkgs/commit/579e7cc779a0cc2b25dad032c1a826fb785109d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/579e7cc779a0cc2b25dad032c1a826fb785109d1..pull/457006/head))
Merge: [`28b5c671656c2ddbf91fdc486ae968da7503a3c1`](https://github.com/NixOS/nixpkgs/commit/28b5c671656c2ddbf91fdc486ae968da7503a3c1)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/18957396887

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 84 packages built:

- appdaemon
- appdaemon.dist
- gdbgui
- gdbgui.dist
- home-assistant-component-tests.ambient_network
- home-assistant-component-tests.ambient_station
- home-assistant-component-tests.august
- home-assistant-component-tests.yale
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- open-webui
- open-webui.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerhub
- powerhub.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.flask-socketio
- python312Packages.flask-socketio.dist
- python312Packages.locust
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.locust.dist
- python312Packages.nicegui
- python312Packages.nicegui-highcharts
- python312Packages.nicegui-highcharts.dist
- python312Packages.nicegui.dist
- python312Packages.python-socketio
- python312Packages.python-socketio.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.uptime-kuma-api
- python312Packages.uptime-kuma-api.dist
- python312Packages.yalexs
- python312Packages.yalexs.dist
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.locust.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.yalexs
- python313Packages.yalexs.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist

  :white_check_mark: 74 packages built:

- appdaemon
- appdaemon.dist
- gdbgui
- gdbgui.dist
- home-assistant-component-tests.ambient_network
- home-assistant-component-tests.ambient_station
- home-assistant-component-tests.august
- home-assistant-component-tests.yale
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerhub
- powerhub.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.flask-socketio
- python312Packages.flask-socketio.dist
- python312Packages.locust
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.locust.dist
- python312Packages.nicegui
- python312Packages.nicegui-highcharts
- python312Packages.nicegui-highcharts.dist
- python312Packages.nicegui.dist
- python312Packages.python-socketio
- python312Packages.python-socketio.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.uptime-kuma-api
- python312Packages.uptime-kuma-api.dist
- python312Packages.yalexs
- python312Packages.yalexs.dist
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.locust.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.yalexs
- python313Packages.yalexs.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python312Packages.locust
- python312Packages.locust.dist
- python313Packages.locust
- python313Packages.locust.dist

  :white_check_mark: 72 packages built:

- appdaemon
- appdaemon.dist
- gdbgui
- gdbgui.dist
- onionshare
- onionshare.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerhub
- powerhub.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.flask-socketio
- python312Packages.flask-socketio.dist
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.nicegui
- python312Packages.nicegui-highcharts
- python312Packages.nicegui-highcharts.dist
- python312Packages.nicegui.dist
- python312Packages.python-socketio
- python312Packages.python-socketio.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.uptime-kuma-api
- python312Packages.uptime-kuma-api.dist
- python312Packages.yalexs
- python312Packages.yalexs.dist
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.yalexs
- python313Packages.yalexs.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python312Packages.locust
- python312Packages.locust.dist
- python313Packages.locust
- python313Packages.locust.dist

  :white_check_mark: 72 packages built:

- appdaemon
- appdaemon.dist
- gdbgui
- gdbgui.dist
- onionshare
- onionshare.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerhub
- powerhub.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.flask-socketio
- python312Packages.flask-socketio.dist
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.nicegui
- python312Packages.nicegui-highcharts
- python312Packages.nicegui-highcharts.dist
- python312Packages.nicegui.dist
- python312Packages.python-socketio
- python312Packages.python-socketio.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.uptime-kuma-api
- python312Packages.uptime-kuma-api.dist
- python312Packages.yalexs
- python312Packages.yalexs.dist
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.yalexs
- python313Packages.yalexs.dist
