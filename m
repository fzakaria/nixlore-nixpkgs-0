From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: fix some component tests
Date: Thu, 05 Mar 2026 16:32:32 +0000
Message-ID: <496802.c4006321227@nixpkgs.nixlore.dev>
In-Reply-To: <496802@nixpkgs.nixlore.dev>
References: <496802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496802#issuecomment-4006321227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496802`
Commit: `fcffc93410170713a89763c78de7d81899a69f74`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-component-tests.shelly
- tests.home-assistant-component-tests.watts

  :white_check_mark: 174 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- calcure
- calcure.dist
- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- python313Packages.aioasuswrt
- python313Packages.aioasuswrt.dist
- python313Packages.aiodukeenergy
- python313Packages.aiodukeenergy.dist
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python313Packages.cookidoo-api
- python313Packages.cookidoo-api.dist
- python313Packages.energyzero
- python313Packages.energyzero.dist
- python313Packages.holidays
- python313Packages.holidays.dist
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.imeon-inverter-api
- python313Packages.imeon-inverter-api.dist
- python313Packages.meteo-lt-pkg
- python313Packages.meteo-lt-pkg.dist
- python313Packages.nsapi
- python313Packages.nsapi.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- python313Packages.pyspeex-noise
- python313Packages.pyspeex-noise.dist
- python314Packages.aioasuswrt
- python314Packages.aioasuswrt.dist
- python314Packages.aiodukeenergy
- python314Packages.aiodukeenergy.dist
- python314Packages.arelle
- python314Packages.arelle-headless
- python314Packages.arelle-headless.dist
- python314Packages.arelle-headless.doc
- python314Packages.arelle.dist
- python314Packages.arelle.doc
- python314Packages.cookidoo-api
- python314Packages.cookidoo-api.dist
- python314Packages.energyzero
- python314Packages.energyzero.dist
- python314Packages.holidays
- python314Packages.holidays.dist
- python314Packages.imeon-inverter-api
- python314Packages.imeon-inverter-api.dist
- python314Packages.meteo-lt-pkg
- python314Packages.meteo-lt-pkg.dist
- python314Packages.nsapi
- python314Packages.nsapi.dist
- python314Packages.prophet
- python314Packages.prophet.dist
- python314Packages.pyspeex-noise
- python314Packages.pyspeex-noise.dist
- tests.home-assistant-component-tests.acaia
- tests.home-assistant-component-tests.airthings_ble
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.anthropic
- tests.home-assistant-component-tests.aranet
- tests.home-assistant-component-tests.assist_pipeline
- tests.home-assistant-component-tests.assist_satellite
- tests.home-assistant-component-tests.asuswrt
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.bluemaestro
- tests.home-assistant-component-tests.bluetooth_adapters
- tests.home-assistant-component-tests.bluetooth_le_tracker
- tests.home-assistant-component-tests.bthome
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.cookidoo
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.dialogflow
- tests.home-assistant-component-tests.dormakaba_dkey
- tests.home-assistant-component-tests.duke_energy
- tests.home-assistant-component-tests.energyzero
- tests.home-assistant-component-tests.eq3btsmart
- tests.home-assistant-component-tests.esphome
- tests.home-assistant-component-tests.eufylife_ble
- tests.home-assistant-component-tests.fjaraskupan
- tests.home-assistant-component-tests.gardena_bluetooth
- tests.home-assistant-component-tests.geofency
- tests.home-assistant-component-tests.google_generative_ai_conversation
- tests.home-assistant-component-tests.govee_ble
- tests.home-assistant-component-tests.gpslogger
- tests.home-assistant-component-tests.holiday
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.hue_ble
- tests.home-assistant-component-tests.husqvarna_automower_ble
- tests.home-assistant-component-tests.ibeacon
- tests.home-assistant-component-tests.idasen_desk
- tests.home-assistant-component-tests.ifttt
- tests.home-assistant-component-tests.imeon_inverter
- tests.home-assistant-component-tests.improv_ble
- tests.home-assistant-component-tests.inkbird
- tests.home-assistant-component-tests.iron_os
- tests.home-assistant-component-tests.kegtron
- tests.home-assistant-component-tests.keymitt_ble
- tests.home-assistant-component-tests.kulersky
- tests.home-assistant-component-tests.lamarzocco
- tests.home-assistant-component-tests.ld2410_ble
- tests.home-assistant-component-tests.leaone
- tests.home-assistant-component-tests.led_ble
- tests.home-assistant-component-tests.locative
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.mailgun
- tests.home-assistant-component-tests.medcom_ble
- tests.home-assistant-component-tests.melnor
- tests.home-assistant-component-tests.meteo_lt
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.moat
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.mopeka
- tests.home-assistant-component-tests.motionblinds_ble
- tests.home-assistant-component-tests.nederlandse_spoorwegen
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.ollama
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.open_router
- tests.home-assistant-component-tests.openai_conversation
- tests.home-assistant-component-tests.oralb
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.private_ble_device
- tests.home-assistant-component-tests.probe_plus
- tests.home-assistant-component-tests.qingping
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.rapt_ble
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.ruuvitag_ble
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.sensirion_ble
- tests.home-assistant-component-tests.sensorpro
- tests.home-assistant-component-tests.sensorpush
- tests.home-assistant-component-tests.sleep_as_android
- tests.home-assistant-component-tests.snooz
- tests.home-assistant-component-tests.swiss_public_transport
- tests.home-assistant-component-tests.switchbot
- tests.home-assistant-component-tests.thermobeacon
- tests.home-assistant-component-tests.thermopro
- tests.home-assistant-component-tests.tilt_ble
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.traccar
- tests.home-assistant-component-tests.twilio
- tests.home-assistant-component-tests.voip
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.workday
- tests.home-assistant-component-tests.wyoming
- tests.home-assistant-component-tests.xiaomi_ble
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yalexs_ble
- tests.home-assistant-component-tests.yolink

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.shelly
<pre>2026-03-05 16:31:58.674 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency
2026-03-05 16:31:58.674 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency_value
--------------------------- snapshot report summary ----------------------------
524 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/shelly/test_binary_sensor.py::test_rpc_sleeping_binary_sensor - assert None
FAILED tests/components/shelly/test_config_flow.py::test_user_flow_select_ble_device - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_requires_auth - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_sensor.py::test_rpc_sleeping_sensor_with_channel_name - AssertionError: assert &lt;state sensor.test_name_test_channel_name_temperatur...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
============== 8 failed, 603 passed, 6 errors in 60.89s (0:01:00) ==============</pre>

tests.home-assistant-component-tests.watts
<pre>  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1532, in _async_init
    result = await self._async_handle_step(flow, flow.init_step, data)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/components/conftest.py&quot;, line 998, in _flow_manager_async_handle_step
    result = await _original_flow_manager_async_handle_step(self, flow, *args)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/data_entry_flow.py&quot;, line 479, in _async_handle_step
    self._raise_if_step_does_not_exist(flow, step_id)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/data_entry_flow.py&quot;, line 572, in _raise_if_step_does_not_exist
    raise UnknownStep(
        f&quot;Handler {flow.__class__.__name__} doesn&#x27;t support step {step_id}&quot;
    )
homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;t support step reauth
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/watts/test_init.py::test_setup_entry_auth_failed - homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;...
ERROR tests/components/watts/test_init.py::test_setup_entry_discover_devices_errors[exception0-ConfigEntryState.SETUP_ERROR] - homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;...
========================= 29 passed, 2 errors in 3.10s =========================</pre>
