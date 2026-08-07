From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable some more flaky tests
Date: Fri, 07 Aug 2026 16:05:12 +0000
Message-ID: <549921.c5219327653@nixpkgs.nixlore.dev>
In-Reply-To: <549921@nixpkgs.nixlore.dev>
References: <549921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549921#issuecomment-5219327653
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549921`
Commit: [`ea14516e85f3fb4a8aef054c16acb1f00fd69ed7`](https://github.com/NixOS/nixpkgs/commit/ea14516e85f3fb4a8aef054c16acb1f00fd69ed7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea14516e85f3fb4a8aef054c16acb1f00fd69ed7..pull/549921/head))
Merge: [`d06725a9bf28aa83d08db1f9d4558409fc472e17`](https://github.com/NixOS/nixpkgs/commit/d06725a9bf28aa83d08db1f9d4558409fc472e17)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31194613454/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.oref_alert

  :white_check_mark: 35 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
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
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.oref_alert

  :white_check_mark: 34 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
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
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
