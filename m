From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: remove stale disabled tests
Date: Wed, 16 Sep 2026 06:59:08 +0000
Message-ID: <563789.c5693361689@nixpkgs.nixlore.dev>
In-Reply-To: <563789@nixpkgs.nixlore.dev>
References: <563789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563789#issuecomment-5693361689
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563789`
Commit: [`0d8452321dd894b68207a90611f35d5809b58af5`](https://github.com/NixOS/nixpkgs/commit/0d8452321dd894b68207a90611f35d5809b58af5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d8452321dd894b68207a90611f35d5809b58af5..pull/563789/head))
Merge: [`65d2c836b1aedd954ed55ab864a371d62c011aac`](https://github.com/NixOS/nixpkgs/commit/65d2c836b1aedd954ed55ab864a371d62c011aac)

Triggered by @JamieMagee (1358764)
Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/35064742419/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.thewatchman
:white_check_mark: 32 packages built:

- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.localthings
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.yandex-station
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api
- home-assistant-custom-components.systemair
- home-assistant-custom-components.waste_collection_schedule

---
### `aarch64-linux`
:x: 2 packages failed to build:

- home-assistant-custom-components.moonraker
- home-assistant-custom-components.pirate-weather
:white_check_mark: 34 packages built:

- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.dreo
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
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.systemair
- home-assistant-custom-components.yandex-station
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.waste_collection_schedule
