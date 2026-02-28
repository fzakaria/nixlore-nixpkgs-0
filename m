From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyturbojpeg: 2.0.0 -> 2.2.0
Date: Sat, 28 Feb 2026 17:57:48 +0000
Message-ID: <495244.c3977503069@nixpkgs.nixlore.dev>
In-Reply-To: <495244@nixpkgs.nixlore.dev>
References: <495244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495244#issuecomment-3977503069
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

  :x: 69 packages failed to build:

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
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python314Packages.pyturbojpeg
- python314Packages.pyturbojpeg.dist
- tests.home-assistant-component-tests.abode
- tests.home-assistant-component-tests.agent_dvr
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.axis
- tests.home-assistant-component-tests.canary
- tests.home-assistant-component-tests.color_extractor
- tests.home-assistant-component-tests.demo
- tests.home-assistant-component-tests.dremel_3d_printer
- tests.home-assistant-component-tests.emulated_kasa
- tests.home-assistant-component-tests.esphome
- tests.home-assistant-component-tests.foscam
- tests.home-assistant-component-tests.freebox
- tests.home-assistant-component-tests.google_generative_ai_conversation
- tests.home-assistant-component-tests.group
- tests.home-assistant-component-tests.ifttt
- tests.home-assistant-component-tests.image_processing
- tests.home-assistant-component-tests.local_file
- tests.home-assistant-component-tests.locative
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.mailgun
- tests.home-assistant-component-tests.media_player
- tests.home-assistant-component-tests.microsoft_face_identify
- tests.home-assistant-component-tests.mjpeg
- tests.home-assistant-component-tests.motioneye
- tests.home-assistant-component-tests.mqtt
- tests.home-assistant-component-tests.ollama
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.open_router
- tests.home-assistant-component-tests.openai_conversation
- tests.home-assistant-component-tests.openalpr_cloud
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.prosegur
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.sensor
- tests.home-assistant-component-tests.sighthound
- tests.home-assistant-component-tests.skybell
- tests.home-assistant-component-tests.stream
- tests.home-assistant-component-tests.switch
- tests.home-assistant-component-tests.switch_as_x
- tests.home-assistant-component-tests.synology_dsm
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.tplink
- tests.home-assistant-component-tests.uvc
- tests.home-assistant-component-tests.watts
- tests.home-assistant-component-tests.websocket_api
- tests.home-assistant-component-tests.yale

  :white_check_mark: 61 packages built:

- home-assistant
- home-assistant.dist
- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
- python313Packages.pyturbojpeg
- python313Packages.pyturbojpeg.dist
- tests.home-assistant-component-tests.ai_task
- tests.home-assistant-component-tests.air_quality
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.android_ip_webcam
- tests.home-assistant-component-tests.anthropic
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.blink
- tests.home-assistant-component-tests.buienradar
- tests.home-assistant-component-tests.camera
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.dialogflow
- tests.home-assistant-component-tests.doorbird
- tests.home-assistant-component-tests.environment_canada
- tests.home-assistant-component-tests.fully_kiosk
- tests.home-assistant-component-tests.generic
- tests.home-assistant-component-tests.geofency
- tests.home-assistant-component-tests.go2rtc
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.gpslogger
- tests.home-assistant-component-tests.hikvision
- tests.home-assistant-component-tests.homeassistant
- tests.home-assistant-component-tests.homekit
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.hyperion
- tests.home-assistant-component-tests.logbook
- tests.home-assistant-component-tests.microsoft_face
- tests.home-assistant-component-tests.microsoft_face_detect
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.nest
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.octoprint
- tests.home-assistant-component-tests.onvif
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.prusalink
- tests.home-assistant-component-tests.push
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.reolink
- tests.home-assistant-component-tests.ring
- tests.home-assistant-component-tests.roku
- tests.home-assistant-component-tests.sleep_as_android
- tests.home-assistant-component-tests.tasmota
- tests.home-assistant-component-tests.traccar
- tests.home-assistant-component-tests.trafikverket_camera
- tests.home-assistant-component-tests.tuya
- tests.home-assistant-component-tests.twilio
- tests.home-assistant-component-tests.unifiprotect
- tests.home-assistant-component-tests.universal
- tests.home-assistant-component-tests.vivotek
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yolink

---

Error logs: `x86_64-linux`

home-assistant-custom-components.elegoo_printer
<pre>error: cannot open connection to remote store &#x27;daemon&#x27;: error: read failed: Connection reset by peer</pre>

tests.home-assistant-component-tests.google_generative_ai_conversation
<pre>2026-02-28 17:57:18.135 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new stt.google_generative_ai_conversation entity: stt.google_ai_stt
2026-02-28 17:57:18.138 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded ffmpeg from homeassistant.components.ffmpeg
2026-02-28 17:57:18.140 INFO     MainThread homeassistant.setup:setup.py:393 Setting up ffmpeg
2026-02-28 17:57:18.143 INFO     MainThread asyncio:base_events.py:1806 execute program &#x27;/nix/store/75irmsz3sqlv7lg6w593vn9hhzh8afpn-ffmpeg-headless-8.0.1-bin/bin/ffmpeg&#x27;: &lt;_UnixSubprocessTransport pid=566 running stdin=&lt;_UnixWritePipeTransport fd=29 idle bufsize=0&gt; stdout=&lt;_UnixReadPipeTransport fd=30 polling&gt;&gt;
2026-02-28 17:57:18.159 INFO     MainThread asyncio:unix_events.py:570 &lt;_UnixReadPipeTransport fd=30 polling&gt; was closed by peer
2026-02-28 17:57:18.160 INFO     MainThread asyncio:base_subprocess.py:236 &lt;_UnixSubprocessTransport pid=566 running stdin=&lt;_UnixWritePipeTransport closed fd=29 closed&gt; stdout=&lt;_UnixReadPipeTransport closed fd=30 closed&gt;&gt; exited with return code 0
2026-02-28 17:57:18.161 INFO     MainThread homeassistant.setup:setup.py:393 Setting up tts
2026-02-28 17:57:18.165 INFO     MainThread homeassistant.components.tts:entity_platform.py:440 Setting up google_generative_ai_conversation.tts
2026-02-28 17:57:18.166 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new tts.google_generative_ai_conversation entity: tts.google_ai_tts
=============================== warnings summary ===============================
tests/components/google_generative_ai_conversation/test_diagnostics.py::test_diagnostics
  /nix/store/zangynhbx91blh0k3zmqs8b3xxdz7568-python3.13-google-genai-1.63.0/lib/python3.13/site-packages/google/genai/_api_client.py:765: DeprecationWarning: Inheritance class AiohttpClientSession from ClientSession is discouraged
    class AiohttpClientSession(aiohttp.ClientSession):  # type: ignore[misc]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 6 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/google_generative_ai_conversation/test_init.py::test_devices - AssertionError: assert [+ received] == [- snapshot]
================== 1 failed, 109 passed, 1 warning in 19.55s ===================</pre>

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
========================= 29 passed, 2 errors in 4.48s =========================</pre>
