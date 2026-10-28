From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioesphomeapi: 46.6.0 -> 46.23.0
Date: Wed, 28 Oct 2026 01:06:39 +0000
Message-ID: <579856.c6457893909@nixpkgs.nixlore.dev>
In-Reply-To: <579856@nixpkgs.nixlore.dev>
References: <579856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579856#issuecomment-6457893909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579856`
Commit: `a46a6e737657ac08f9c99b5a7e72ef76cd7a11fd`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.aioesphomeapi
- python313Packages.bleak-esphome
- tests.home-assistant-components.teslemetry
- tests.home-assistant-components.velbus

  ✅ 215 packages built:

- home-assistant-custom-components.solax_modbus
- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.aiorussound
- python313Packages.arcam-fmj
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.solis_modbus
- python313Packages.bellows
- python313Packages.denon-rs232
- python313Packages.flexit-modbus
- python313Packages.fronius-modbus
- python313Packages.modbus-connection
- python313Packages.dsmr-parser
- python313Packages.lg-rs232-tv
- python313Packages.pymonoprice
- python313Packages.pysma
- python313Packages.pystiebeleltron
- python313Packages.samsung-exlink
- python313Packages.serialx
- python313Packages.pyblackbird
- python313Packages.sofar-modbus
- python313Packages.tmodbus
- python313Packages.tonewinner-rs232
- python313Packages.ultraheat-api
- python313Packages.solaredged
- python313Packages.upb-lib
- python313Packages.velbus-aio
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python313Packages.kaco-modbus
- python314Packages.aiorussound
- python314Packages.aioesphomeapi
- python313Packages.pysml
- python314Packages.arcam-fmj
- python314Packages.denon-rs232
- python314Packages.dsmr-parser
- python314Packages.bellows
- python313Packages.universal-silabs-flasher
- python314Packages.fronius-modbus
- python314Packages.flexit-modbus
- python314Packages.modbus-connection
- python314Packages.lg-rs232-tv
- python314Packages.pyblackbird
- python314Packages.pymonoprice
- python314Packages.pysma
- python314Packages.pystiebeleltron
- python314Packages.bleak-esphome
- python314Packages.serialx
- python314Packages.samsung-exlink
- python314Packages.kaco-modbus
- python314Packages.tmodbus
- python314Packages.pysml
- python314Packages.sofar-modbus
- python314Packages.solaredged
- python314Packages.ultraheat-api
- python314Packages.upb-lib
- python314Packages.tonewinner-rs232
- python314Packages.velbus-aio
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.universal-silabs-flasher
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.aranet
- tests.home-assistant-components.arcam_fmj
- tests.home-assistant-components.acaia
- tests.home-assistant-components.aurora_abb_powerone
- tests.home-assistant-components.analytics
- tests.home-assistant-components.avea
- tests.home-assistant-components.backup
- tests.home-assistant-components.besen
- tests.home-assistant-components.blackbird
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.casper_glow
- esphome
- tests.home-assistant-components.alexa
- tests.home-assistant-components.cloud
- tests.home-assistant-components.crownstone
- tests.home-assistant-components.cast
- tests.home-assistant-components.denon_rs232
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.automation
- tests.home-assistant-components.dsmr
- tests.home-assistant-components.edl21
- tests.home-assistant-components.enocean
- tests.home-assistant-components.esphome
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.eurotronic_cometblue
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.flexit
- tests.home-assistant-components.fronius
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.http
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.insteon
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.kaco_modbus
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.landisgyr_heat_meter
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.lg_tv_rs232
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.melnor
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.moat
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.modbus
- tests.home-assistant-components.modem_callerid
- tests.home-assistant-components.monoprice
- tests.home-assistant-components.monzo
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.oralb
- tests.home-assistant-components.otbr
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rachio
- tests.home-assistant-components.rainforest_raven
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.rfxtrx
- tests.home-assistant-components.route_b_smart_meter
- tests.home-assistant-components.russound_rio
- tests.home-assistant-components.ruuvi_gateway
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.samsung_exlink
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.default_config
- tests.home-assistant-components.script
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sma
- tests.home-assistant-components.smlight
- tests.home-assistant-components.august
- tests.home-assistant-components.snooz
- tests.home-assistant-components.shelly
- tests.home-assistant-components.sofar
- tests.home-assistant-components.stiebel_eltron
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.teleinfo
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.miele
- esphome-device-builder
- tests.home-assistant-components.solaredge_modbus
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.upb
- tests.home-assistant-components.usb
- tests.home-assistant-components.toon
- tests.home-assistant-components.tonewinner
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.withings
- tests.home-assistant-components.watts
- tests.home-assistant-components.yale
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.yolink
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.zha
- tests.home-assistant-components.yalexs_ble
- zigpy-cli
- tests.home-assistant-components.togrill

---

Error logs: `x86_64-linux`

python313Packages.aioesphomeapi
<pre>adding &#x27;bench/raw_ble_plain_text.py&#x27;
adding &#x27;bench/raw_ble_plain_text_with_callback.py&#x27;
adding &#x27;aioesphomeapi-46.23.0.dist-info/METADATA&#x27;
adding &#x27;aioesphomeapi-46.23.0.dist-info/WHEEL&#x27;
adding &#x27;aioesphomeapi-46.23.0.dist-info/entry_points.txt&#x27;
adding &#x27;aioesphomeapi-46.23.0.dist-info/top_level.txt&#x27;
adding &#x27;aioesphomeapi-46.23.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aioesphomeapi-46.23.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aioesphomeapi-46.23.0...OK
Repacking wheel as ./aioesphomeapi-46.23.0-cp313-cp313-linux_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 33 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aioesphomeapi-46.23.0-cp313-cp313-linux_x86_64.whl
  - backports-zstd not installed</pre>

tests.home-assistant-components.teslemetry
<pre>=========================== short test summary info ============================
FAILED tests/components/teslemetry/test_binary_sensor.py::test_binary_sensors_streaming - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover - AssertionError
FAILED tests/components/teslemetry/test_cover.py::test_cover_alt - AssertionError
FAILED tests/components/teslemetry/test_cover.py::test_cover_none - AssertionError
FAILED tests/components/teslemetry/test_cover.py::test_cover_noscope - AssertionError
FAILED tests/components/teslemetry/test_cover.py::test_cover_cybertruck - AssertionError
FAILED tests/components/teslemetry/test_cover.py::test_cover_services - AssertionError: Expected &#x27;window_control&#x27; to have been called once. Called ...
FAILED tests/components/teslemetry/test_cover.py::test_cover_command_errors[response0] - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/teslemetry/test_cover.py::test_cover_command_errors[response1] - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/teslemetry/test_cover.py::test_cover_command_errors[response2] - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/teslemetry/test_cover.py::test_cover_command_errors[response3] - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/teslemetry/test_cover.py::test_cover_command_exception - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming_windows_restore[closed] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming_windows_restore[open_window_closes] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming_windows_restore[other_window_still_open] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming_windows_restore[no_extra_data_closed] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/teslemetry/test_cover.py::test_cover_streaming_windows_restore[no_extra_data_open] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
================== 18 failed, 510 passed in 80.99s (0:01:20) ===================</pre>

tests.home-assistant-components.velbus
<pre>2026-10-28 00:52:35.720 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.dimmer_full_name_dimmer
2026-10-28 00:52:35.721 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.bedroom_kid_1_led_buttonon
2026-10-28 00:52:35.722 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-10-28 00:52:35.725 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-10-28 00:52:35.726 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-10-28 00:52:35.728 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-10-28 00:52:35.728 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-10-28 00:52:35.730 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-10-28 00:52:35.732 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-10-28 00:52:35.733 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-10-28 00:52:35.734 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-10-28 00:52:35.735 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
2026-10-28 00:52:35.737 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-10-28 00:52:35.739 INFO     MainThread homeassistant.components.switch:entity_platform.py:484 Setting up velbus.switch
2026-10-28 00:52:35.741 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new switch.velbus entity: switch.living_room_relayname
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
========================= 78 passed, 1 error in 19.15s =========================</pre>
