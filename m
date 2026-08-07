From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant.python3Packages.pytest-homeassistant-custom-component: fix e2e tests
Date: Fri, 07 Aug 2026 16:27:45 +0000
Message-ID: <549900.c5219548158@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900#issuecomment-5219548158
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549900`
Commit: [`1b61a9765dbbf7ea9b27c3bcb7f9c0fc3cc4c0a9`](https://github.com/NixOS/nixpkgs/commit/1b61a9765dbbf7ea9b27c3bcb7f9c0fc3cc4c0a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b61a9765dbbf7ea9b27c3bcb7f9c0fc3cc4c0a9..pull/549900/head))
Merge: [`46f50ab5532c6d4b491ef46c4ee8f682d70ad8f1`](https://github.com/NixOS/nixpkgs/commit/46f50ab5532c6d4b491ef46c4ee8f682d70ad8f1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31196912083/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.oref_alert

  :white_check_mark: 28 packages built:

- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.yandex-station
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.oref_alert

  :white_check_mark: 29 packages built:

- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.yandex-station
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
