From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyturbojpeg: 2.0.0 -> 2.2.0
Date: Sat, 28 Feb 2026 18:22:51 +0000
Message-ID: <495244.c3977535956@nixpkgs.nixlore.dev>
In-Reply-To: <495244@nixpkgs.nixlore.dev>
References: <495244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495244#issuecomment-3977535956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495244`
Commit: `c7bccbac152f9692b5df8a3c379ff482bba64fc3`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- home-assistant-custom-components.mypyllant
- tests.home-assistant-component-tests.demo
- tests.home-assistant-component-tests.emulated_kasa
- tests.home-assistant-component-tests.image_processing
- tests.home-assistant-component-tests.mqtt
- tests.home-assistant-component-tests.stream
- tests.home-assistant-component-tests.switch
- tests.home-assistant-component-tests.switch_as_x
- tests.home-assistant-component-tests.synology_dsm
- tests.home-assistant-component-tests.tplink
- tests.home-assistant-component-tests.watts

  :white_check_mark: 119 packages built:

- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.pyturbojpeg
- python313Packages.pyturbojpeg.dist
- python314Packages.pyturbojpeg
- python314Packages.pyturbojpeg.dist
- tests.home-assistant-component-tests.abode
- tests.home-assistant-component-tests.agent_dvr
- tests.home-assistant-component-tests.ai_task
- tests.home-assistant-component-tests.air_quality
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.android_ip_webcam
- tests.home-assistant-component-tests.anthropic
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.axis
- tests.home-assistant-component-tests.blink
- tests.home-assistant-component-tests.buienradar
- tests.home-assistant-component-tests.camera
- tests.home-assistant-component-tests.canary
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.color_extractor
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.dialogflow
- tests.home-assistant-component-tests.doorbird
- tests.home-assistant-component-tests.dremel_3d_printer
- tests.home-assistant-component-tests.environment_canada
- tests.home-assistant-component-tests.esphome
- tests.home-assistant-component-tests.foscam
- tests.home-assistant-component-tests.freebox
- tests.home-assistant-component-tests.fully_kiosk
- tests.home-assistant-component-tests.generic
- tests.home-assistant-component-tests.geofency
- tests.home-assistant-component-tests.go2rtc
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.google_generative_ai_conversation
- tests.home-assistant-component-tests.gpslogger
- tests.home-assistant-component-tests.group
- tests.home-assistant-component-tests.hikvision
- tests.home-assistant-component-tests.homeassistant
- tests.home-assistant-component-tests.homekit
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.hyperion
- tests.home-assistant-component-tests.ifttt
- tests.home-assistant-component-tests.local_file
- tests.home-assistant-component-tests.locative
- tests.home-assistant-component-tests.logbook
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.mailgun
- tests.home-assistant-component-tests.media_player
- tests.home-assistant-component-tests.microsoft_face
- tests.home-assistant-component-tests.microsoft_face_detect
- tests.home-assistant-component-tests.microsoft_face_identify
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mjpeg
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.motioneye
- tests.home-assistant-component-tests.nest
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.octoprint
- tests.home-assistant-component-tests.ollama
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.onvif
- tests.home-assistant-component-tests.open_router
- tests.home-assistant-component-tests.openai_conversation
- tests.home-assistant-component-tests.openalpr_cloud
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.prosegur
- tests.home-assistant-component-tests.prusalink
- tests.home-assistant-component-tests.push
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.reolink
- tests.home-assistant-component-tests.ring
- tests.home-assistant-component-tests.roku
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.sensor
- tests.home-assistant-component-tests.sighthound
- tests.home-assistant-component-tests.skybell
- tests.home-assistant-component-tests.sleep_as_android
- tests.home-assistant-component-tests.tasmota
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.traccar
- tests.home-assistant-component-tests.trafikverket_camera
- tests.home-assistant-component-tests.tuya
- tests.home-assistant-component-tests.twilio
- tests.home-assistant-component-tests.unifiprotect
- tests.home-assistant-component-tests.universal
- tests.home-assistant-component-tests.uvc
- tests.home-assistant-component-tests.vivotek
- tests.home-assistant-component-tests.websocket_api
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yolink

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mypyllant
<pre>ERROR tests/test_services.py::test_service_export[test_data2] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data8] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data1] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data4] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data11] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data8] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data6] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data10] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data3] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data11] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data5] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data13] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data9] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data12] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data14] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data15] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data7] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data16] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data17] - KeyError: &#x27;conditions&#x27;
================= 301 passed, 14 skipped, 36 errors in 22.31s ==================</pre>

tests.home-assistant-component-tests.demo
<pre>FAILED tests/components/demo/test_fan.py::test_turn_off[fan.living_room_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_turn_off[fan.ceiling_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_turn_off[fan.percentage_limited_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_turn_off_without_entity_id[fan.living_room_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_turn_off_without_entity_id[fan.ceiling_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_set_direction[fan.living_room_fan] - AssertionError: assert &#x27;forward&#x27; == &#x27;reverse&#x27;
FAILED tests/components/demo/test_fan.py::test_set_preset_mode[fan.living_room_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_set_preset_mode[fan.percentage_limited_fan] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_fan.py::test_increase_decrease_speed[fan.living_room_fan] - assert None == 33
FAILED tests/components/demo/test_fan.py::test_increase_decrease_speed[fan.percentage_limited_fan] - assert None == 33
FAILED tests/components/demo/test_fan.py::test_increase_decrease_speed_with_percentage_step[fan.percentage_limited_fan] - assert 25 == 50
FAILED tests/components/demo/test_fan.py::test_oscillate[fan.living_room_fan] - assert False is True
FAILED tests/components/demo/test_fan.py::test_is_on[fan.ceiling_fan] - AssertionError: assert False
FAILED tests/components/demo/test_media_player.py::test_volume_services - AssertionError: assert 1.0 == 0.5
FAILED tests/components/demo/test_media_player.py::test_playing_pausing - AssertionError: assert &#x27;playing&#x27; == &#x27;paused&#x27;
FAILED tests/components/demo/test_media_player.py::test_play_media - AssertionError: assert &#x27;eyU3bRy2x44&#x27; == &#x27;some_id&#x27;
FAILED tests/components/demo/test_media_player.py::test_grouping - AssertionError: assert [&#x27;media_playe...ayer.kitchen&#x27;] == []
FAILED tests/components/demo/test_switch.py::test_turn_on[switch.decorative_lights] - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/demo/test_water_heater.py::test_turn_on_off - AssertionError: assert &#x27;off&#x27; == &#x27;eco&#x27;
======================= 25 failed, 156 passed in 21.79s ========================</pre>

tests.home-assistant-component-tests.emulated_kasa
<pre>2026-02-28 18:16:45.857 INFO     MainThread homeassistant.components.stt:entity_platform.py:440 Setting up demo.stt
2026-02-28 18:16:45.860 INFO     MainThread homeassistant.setup:setup.py:393 Setting up text
2026-02-28 18:16:45.863 INFO     MainThread homeassistant.components.text:entity_platform.py:440 Setting up demo.text
2026-02-28 18:16:45.865 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text
2026-02-28 18:16:45.867 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.password
2026-02-28 18:16:45.868 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text_with_1_to_5_characters
2026-02-28 18:16:45.870 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text_with_only_lower_case_characters
2026-02-28 18:16:45.873 INFO     MainThread homeassistant.setup:setup.py:393 Setting up valve
2026-02-28 18:16:45.874 INFO     MainThread homeassistant.components.valve:entity_platform.py:440 Setting up demo.valve
2026-02-28 18:16:45.878 INFO     MainThread homeassistant.setup:setup.py:393 Setting up water_heater
2026-02-28 18:16:45.880 INFO     MainThread homeassistant.components.water_heater:entity_platform.py:440 Setting up demo.water_heater
2026-02-28 18:16:45.885 INFO     MainThread homeassistant.setup:setup.py:393 Setting up repairs
2026-02-28 18:16:45.887 INFO     MainThread homeassistant.setup:setup.py:393 Setting up notify
2026-02-28 18:16:45.888 INFO     MainThread homeassistant.components.notify:entity_platform.py:440 Setting up demo.notify
2026-02-28 18:16:45.890 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new notify.demo entity: notify.notifier
2026-02-28 18:16:45.893 ERROR    MainThread homeassistant.components.fan:entity_platform.py:320 The demo platform for the fan integration does not support platform setup. Please remove it from your config.
=========================== short test summary info ============================
FAILED tests/components/emulated_kasa/test_init.py::test_float - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/emulated_kasa/test_init.py::test_template - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
========================= 2 failed, 5 passed in 14.75s =========================</pre>

tests.home-assistant-component-tests.image_processing
<pre>2026-02-28 18:15:13.894 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-02-28 18:15:13.895 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up demo.update
2026-02-28 18:15:13.900 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_update_no_install
2026-02-28 18:15:13.901 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_no_update
2026-02-28 18:15:13.905 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_add_on
2026-02-28 18:15:13.906 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_living_room_bulb_update
2026-02-28 18:15:13.907 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_update_with_progress
2026-02-28 18:15:13.911 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.demo entity: update.demo_update_with_decimal_progress
2026-02-28 18:15:13.913 INFO     MainThread homeassistant.setup:setup.py:393 Setting up water_heater
2026-02-28 18:15:13.915 INFO     MainThread homeassistant.components.water_heater:entity_platform.py:440 Setting up demo.water_heater
2026-02-28 18:15:13.917 INFO     MainThread homeassistant.setup:setup.py:393 Setting up weather
2026-02-28 18:15:13.923 INFO     MainThread homeassistant.components.weather:entity_platform.py:440 Setting up demo.weather
2026-02-28 18:15:13.925 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new weather.demo entity: weather.demo_weather_south
2026-02-28 18:15:13.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new weather.demo entity: weather.demo_weather_north
2026-02-28 18:15:13.933 INFO     MainThread homeassistant.components.image_processing:entity_platform.py:440 Setting up demo.image_processing
2026-02-28 18:15:13.935 ERROR    MainThread homeassistant.components.camera:entity_platform.py:320 The demo platform for the camera integration does not support platform setup. Please remove it from your config.
=========================== short test summary info ============================
FAILED tests/components/image_processing/test_init.py::test_face_event_call - AssertionError: assert &#x27;unknown&#x27; == &#x27;Hans&#x27;
FAILED tests/components/image_processing/test_init.py::test_face_event_call_no_confidence - AssertionError: assert &#x27;0&#x27; == &#x27;4&#x27;
========================= 2 failed, 5 passed in 6.51s ==========================</pre>

tests.home-assistant-component-tests.mqtt
<pre>WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.setup:Setup of domain http took 0.00 seconds
INFO:homeassistant.setup:Setting up file_upload
INFO:homeassistant.setup:Setup of domain file_upload took 0.00 seconds
INFO:homeassistant.setup:Setting up mqtt
INFO:homeassistant.setup:Setup of domain mqtt took 0.00 seconds
------------------------------ Captured log call -------------------------------
2026-02-28 18:17:11.870 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded mqtt from homeassistant.components.mqtt
2026-02-28 18:17:11.871 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded file_upload from homeassistant.components.file_upload
2026-02-28 18:17:11.871 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded http from homeassistant.components.http
2026-02-28 18:17:11.873 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2026-02-28 18:17:11.873 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-02-28 18:17:11.875 INFO     MainThread homeassistant.setup:setup.py:789 Setup of domain http took 0.00 seconds
2026-02-28 18:17:11.875 INFO     MainThread homeassistant.setup:setup.py:393 Setting up file_upload
2026-02-28 18:17:11.876 INFO     MainThread homeassistant.setup:setup.py:789 Setup of domain file_upload took 0.00 seconds
2026-02-28 18:17:11.876 INFO     MainThread homeassistant.setup:setup.py:393 Setting up mqtt
2026-02-28 18:17:11.877 INFO     MainThread homeassistant.setup:setup.py:789 Setup of domain mqtt took 0.00 seconds
=========================== short test summary info ============================
FAILED tests/components/mqtt/test_util.py::test_waiting_for_client_not_loaded - assert 0 == 4
================== 1 failed, 2252 passed in 133.16s (0:02:13) ==================</pre>

tests.home-assistant-component-tests.stream
<pre>ERROR:homeassistant.components.stream:Error from stream worker: Stream ended; no additional packets
DEBUG:homeassistant.components.stream:Stopped stream: %3C_io.BytesIO%20object%20at%200x7fff98648180%3E
ERROR:homeassistant.components.stream.recorder:Recording failed to capture anything
------------------------------ Captured log call -------------------------------
2026-02-28 18:17:06.638 WARNING  MainThread libav.mov,mp4,m4a,3gp,3g2,mj2:common.py:113 Format mov,mp4,m4a,3gp,3g2,mj2 detected only with low score of 1, misdetection possible!
2026-02-28 18:17:06.644 WARNING  MainThread libav.aac:common.py:138 Too many bits 16384.000000 &gt; 12288 per frame requested, clamping to max
2026-02-28 18:17:06.658 DEBUG    MainThread homeassistant.components.stream:__init__.py:442 Started stream: %3C_io.BytesIO%20object%20at%200x7fff98648180%3E
2026-02-28 18:17:06.659 DEBUG    MainThread homeassistant.components.stream:__init__.py:580 Started a stream recording of 30 seconds
2026-02-28 18:17:06.671 ERROR    stream_worker homeassistant.components.stream:__init__.py:491 Error from stream worker: Stream ended; no additional packets
2026-02-28 18:17:06.677 DEBUG    MainThread homeassistant.components.stream:__init__.py:551 Stopped stream: %3C_io.BytesIO%20object%20at%200x7fff98648180%3E
2026-02-28 18:17:06.683 ERROR    SyncWorker_0 homeassistant.components.stream.recorder:recorder.py:182 Recording failed to capture anything
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.components.stream:Stopped stream workers
---------------------------- Captured log teardown -----------------------------
2026-02-28 18:17:06.936 DEBUG    MainThread homeassistant.components.stream:__init__.py:307 Stopped stream workers
=========================== short test summary info ============================
FAILED tests/components/stream/test_recorder.py::test_record_stream_audio[empty-0] - AssertionError: assert False
======================== 1 failed, 68 passed in 39.70s =========================

encoded 0 frames</pre>

tests.home-assistant-component-tests.switch
<pre>2026-02-28 18:17:22.563 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text
2026-02-28 18:17:22.568 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.password
2026-02-28 18:17:22.570 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text_with_1_to_5_characters
2026-02-28 18:17:22.572 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new text.demo entity: text.text_with_only_lower_case_characters
2026-02-28 18:17:22.580 INFO     MainThread homeassistant.setup:setup.py:393 Setting up water_heater
2026-02-28 18:17:22.581 INFO     MainThread homeassistant.components.water_heater:entity_platform.py:440 Setting up demo.water_heater
2026-02-28 18:17:22.591 INFO     MainThread homeassistant.setup:setup.py:393 Setting up repairs
2026-02-28 18:17:22.597 INFO     MainThread homeassistant.setup:setup.py:393 Setting up notify
2026-02-28 18:17:22.600 INFO     MainThread homeassistant.components.notify:entity_platform.py:440 Setting up demo.notify
2026-02-28 18:17:22.608 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new notify.demo entity: notify.notifier
2026-02-28 18:17:22.612 ERROR    MainThread homeassistant.components.switch:entity_platform.py:320 The demo platform for the switch integration does not support platform setup. Please remove it from your config.
--------------------------- Captured stderr teardown ---------------------------
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-1883&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/4mrz863j53x5i8dya4fy0g0q6rpp76qs-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:322&gt; cb=[_run_until_complete_cb() at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/runners.py:100&gt; took 0.147 seconds
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-1892&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/4mrz863j53x5i8dya4fy0g0q6rpp76qs-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:322&gt; wait_for=&lt;_GatheringFuture pending cb=[Task.task_wakeup()] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/tasks.py:765&gt; cb=[_run_until_complete_cb() at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/runners.py:100&gt; took 0.143 seconds
---------------------------- Captured log teardown -----------------------------
2026-02-28 18:17:23.068 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-1883&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/4mrz863j53x5i8dya4fy0g0q6rpp76qs-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:322&gt; cb=[_run_until_complete_cb() at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/runners.py:100&gt; took 0.147 seconds
2026-02-28 18:17:23.225 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-1892&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/4mrz863j53x5i8dya4fy0g0q6rpp76qs-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:322&gt; wait_for=&lt;_GatheringFuture pending cb=[Task.task_wakeup()] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/tasks.py:765&gt; cb=[_run_until_complete_cb() at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/runners.py:100&gt; took 0.143 seconds
=========================== short test summary info ============================
FAILED tests/components/switch/test_light.py::test_switch_service_calls - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
=================== 1 failed, 341 passed in 60.74s (0:01:00) ===================</pre>

tests.home-assistant-component-tests.switch_as_x
<pre>2026-02-28 18:15:26.279 INFO     SyncWorker_2 homeassistant.loader:loader.py:784 Loaded switch_as_x from homeassistant.components.switch_as_x
2026-02-28 18:15:26.280 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch_as_x
2026-02-28 18:15:26.281 INFO     MainThread homeassistant.components.valve:entity_platform.py:440 Setting up switch_as_x.valve
2026-02-28 18:15:26.282 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new valve.switch_as_x entity: valve.decorative_lights
=========================== short test summary info ============================
FAILED tests/components/switch_as_x/test_cover.py::test_service_calls - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_cover.py::test_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_fan.py::test_service_calls - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/switch_as_x/test_fan.py::test_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_light.py::test_light_service_calls - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_light.py::test_switch_service_calls - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_light.py::test_light_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_light.py::test_switch_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_lock.py::test_service_calls - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/switch_as_x/test_lock.py::test_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_siren.py::test_service_calls - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/switch_as_x/test_siren.py::test_service_calls_inverted - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_valve.py::test_service_calls - AssertionError: assert &#x27;on&#x27; == &#x27;off&#x27;
FAILED tests/components/switch_as_x/test_valve.py::test_service_calls_inverted - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
======================= 14 failed, 162 passed in 18.49s ========================</pre>

tests.home-assistant-component-tests.synology_dsm
<pre>    ^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1484, in async_init
    flow, result = await self._async_init(flow_id, handler, context, data)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1532, in _async_init
    result = await self._async_handle_step(flow, flow.init_step, data)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/components/conftest.py&quot;, line 999, in _flow_manager_async_handle_step
    await _check_config_flow_result_translations(
        self, flow, result, translation_errors, ignored_domains
    )
  File &quot;/build/source/tests/components/conftest.py&quot;, line 841, in _check_config_flow_result_translations
    result[&quot;data_schema&quot;],
    ~~~~~~^^^^^^^^^^^^^^^
KeyError: &#x27;data_schema&#x27;
--------------------------- snapshot report summary ----------------------------
8 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/synology_dsm/test_init.py::test_reauth_triggered - KeyError: &#x27;data_schema&#x27;
========================= 70 passed, 1 error in 10.67s =========================</pre>

tests.home-assistant-component-tests.tplink
<pre>    ^
  File &quot;/build/source/homeassistant/components/tplink/config_flow.py&quot;, line 171, in _async_handle_discovery
    result := self._update_config_if_entry_in_setup_error(
              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        current_entry, host, device
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/build/source/homeassistant/components/tplink/config_flow.py&quot;, line 155, in _update_config_if_entry_in_setup_error
    if updates := self._get_config_updates(entry, host, device):
                  ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/tplink/config_flow.py&quot;, line 122, in _get_config_updates
    if entry_data[CONF_HOST] != host:
       ~~~~~~~~~~^^^^^^^^^^^
KeyError: &#x27;host&#x27;
--------------------------- snapshot report summary ----------------------------
161 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/tplink/test_init.py::test_dimmer_switch_unique_id_fix_original_entity_still_exists - KeyError: &#x27;host&#x27;
=================== 216 passed, 1 error in 95.32s (0:01:35) ====================</pre>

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
======================== 29 passed, 2 errors in 23.14s =========================</pre>
