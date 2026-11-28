From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 4.9.0 -> 4.9.1
Date: Sat, 28 Nov 2026 11:11:47 +0000
Message-ID: <583523.c7238389799@nixpkgs.nixlore.dev>
In-Reply-To: <583523@nixpkgs.nixlore.dev>
References: <583523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583523#issuecomment-7238389799
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`81e4354`](https://github.com/Defelo/nixpkgs-review-gha/commit/81e4354976f6e10b2d2d20c4bbd26e1de74280fc))

Command: `nixpkgs-review pr 583523`
Commit: [`4fbb7193524489786f3c0671e89500eb38911124`](https://github.com/NixOS/nixpkgs/commit/4fbb7193524489786f3c0671e89500eb38911124) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fbb7193524489786f3c0671e89500eb38911124..pull/583523/head))
Merge: [`b2740073364b8a1362a8d852ecd92c826500728d`](https://github.com/NixOS/nixpkgs/commit/b2740073364b8a1362a8d852ecd92c826500728d)

Triggered by @jackrosenberg (56937175)
Logs: https://github.com/jackrosenberg/nixpkgs-review-gha/actions/runs/46137255722/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- home-assistant-custom-components.volkswagencarnet
:x: 5 packages failed to build:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
:white_check_mark: 37 packages built:

- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.anker_solix_official
- home-assistant
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.localthings
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.philips-sonicare-ble
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.solis_modbus
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.systemair
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.spook
- home-assistant-custom-components.flightradar24
- home-assistant-custom-components.waste_collection_schedule
- python314Packages.vtherm-api
- tests.home-assistant-components.hue
- python314Packages.aiohue
- python313Packages.aiohue

---
### `aarch64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- home-assistant-custom-components.volkswagencarnet
:x: 5 packages failed to build:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
:white_check_mark: 37 packages built:

- home-assistant
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.anker_solix_official
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.frigate
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.localthings
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.philips-sonicare-ble
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.solis_modbus
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.systemair
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.spook
- home-assistant-custom-components.flightradar24
- python314Packages.aiohue
- python314Packages.vtherm-api
- tests.home-assistant-components.hue
- home-assistant-custom-components.waste_collection_schedule
- python313Packages.aiohue

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.aiohue
- python314Packages.aiohue
