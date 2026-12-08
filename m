From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 1.1.0 -> 1.3.0
Date: Tue, 08 Dec 2026 20:01:39 +0000
Message-ID: <597832.c7529513361@nixpkgs.nixlore.dev>
In-Reply-To: <597832@nixpkgs.nixlore.dev>
References: <597832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597832#issuecomment-7529513361
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597832`
Commit: `f44ad76157ff73d49b820fd46b026a7ddde21e3c`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- angr-management
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 86 packages built:

- activitywatch
- appdaemon
- aw-notify
- btrpa-scan
- faraday-agent-dispatcher
- gdbgui
- home-assistant-custom-components.homewhiz
- home-assistant-custom-components.sensi
- maestral
- maestral-gui
- matrix-zulip-bridge
- music-assistant
- nixos-test-driver
- onionshare
- onionshare-gui
- open-webui
- ouster-cli
- owocr
- powerhub
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.bidict
- python313Packages.biosppy
- python313Packages.bumps
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- python313Packages.gekitchen
- python313Packages.item-synchronizer
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.maestral
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.ouster-sdk
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.reflex
- python313Packages.rosbags
- python313Packages.sasmodels
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python314Packages.biosppy
- python314Packages.bumps
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python314Packages.gekitchen
- python314Packages.item-synchronizer
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.maestral
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.ouster-sdk
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.reflex
- python314Packages.rosbags
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- romm
- sasview
- shelfmark
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.august
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.yale
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ttnn-visualizer
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- angr-management
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 85 packages built:

- activitywatch
- appdaemon
- aw-notify
- btrpa-scan
- faraday-agent-dispatcher
- gdbgui
- home-assistant-custom-components.homewhiz
- home-assistant-custom-components.sensi
- maestral
- maestral-gui
- matrix-zulip-bridge
- music-assistant
- nixos-test-driver
- onionshare
- onionshare-gui
- open-webui
- ouster-cli
- owocr
- powerhub
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.bidict
- python313Packages.biosppy
- python313Packages.bumps
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- python313Packages.gekitchen
- python313Packages.item-synchronizer
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.maestral
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.ouster-sdk
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.reflex
- python313Packages.rosbags
- python313Packages.sasmodels
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python314Packages.biosppy
- python314Packages.bumps
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python314Packages.gekitchen
- python314Packages.item-synchronizer
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.maestral
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.ouster-sdk
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.reflex
- python314Packages.rosbags
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- romm
- shelfmark
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.august
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.yale
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ttnn-visualizer
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin`

  ❌ 8 packages failed to build:

- aw-notify
- maestral
- python313Packages.desktop-notifier
- python313Packages.maestral
- python313Packages.yalexs
- python314Packages.desktop-notifier
- python314Packages.maestral
- python314Packages.yalexs

  ✅ 61 packages built:

- appdaemon
- btrpa-scan
- darwin.linux-builder
- darwin.linux-builder-x86_64
- faraday-agent-dispatcher
- gdbgui
- matrix-zulip-bridge
- nixos-test-driver
- onionshare
- open-webui
- ouster-cli
- powerhub
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.bidict
- python313Packages.biosppy
- python313Packages.bumps
- python313Packages.declinate
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- python313Packages.gekitchen
- python313Packages.item-synchronizer
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.ouster-sdk
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.reflex
- python313Packages.rosbags
- python313Packages.sasmodels
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python314Packages.biosppy
- python314Packages.bumps
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python314Packages.gekitchen
- python314Packages.item-synchronizer
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.ouster-sdk
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.reflex
- python314Packages.rosbags
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- shelfmark
- ty
- vscode-extensions.astral-sh.ty

---

Error logs: `aarch64-darwin`

python313Packages.desktop-notifier
<pre>adding &#x27;desktop_notifier/backends/dbus.py&#x27;
adding &#x27;desktop_notifier/backends/dummy.py&#x27;
adding &#x27;desktop_notifier/backends/macos.py&#x27;
adding &#x27;desktop_notifier/backends/macos_support.py&#x27;
adding &#x27;desktop_notifier/backends/winrt.py&#x27;
adding &#x27;desktop_notifier/resources/__init__.py&#x27;
adding &#x27;desktop_notifier/resources/python.png&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/METADATA&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/WHEEL&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/top_level.txt&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built desktop_notifier-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for desktop_notifier-6.3.0-py3-none-any.whl
  - rubicon-objc&gt;=0.5.7 not satisfied by version 0.5.3</pre>

python313Packages.yalexs
<pre>tests/test_authenticator_common.py::test_process_refreshed_access_token_missing_exp_warns PASSED [ 76%]
tests/test_backports_enum.py::test_strenum_stores_string_value PASSED    [ 77%]
tests/test_backports_enum.py::test_strenum_rejects_non_string_value PASSED [ 77%]
tests/test_backports_enum.py::test_strenum_auto_unsupported PASSED       [ 77%]
tests/test_bridge.py::test_bridge_detail_exposes_status_and_flags PASSED [ 77%]
tests/test_bridge.py::test_bridge_detail_status_is_none_when_payload_omits_it PASSED [ 78%]
tests/test_bridge.py::test_bridge_detail_optional_fields_are_none PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_unknown_when_current_missing_or_offline PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_timestamps_pass_through PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_timestamps_default_to_none PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_set_online_toggles_current PASSED [ 79%]
tests/test_capabilities.py::test_async_get_device_capabilities FAILED    [ 79%]
tests/test_capabilities.py::test_lock_detail_unlatch_supported_with_capabilities PASSED [ 79%]
tests/test_capabilities.py::test_lock_detail_unlatch_supported_fallback_to_type PASSED [ 79%]
tests/test_capabilities.py::test_lock_detail_unlatch_supported_capabilities_override PASSED [ 80%]
tests/test_capabilities.py::test_lock_detail_set_capabilities PASSED     [ 80%]
tests/test_doorbell.py::test_doorbell_status_helpers_and_repr PASSED     [ 80%]
tests/test_doorbell.py::test_doorbell_detail_battery_soc_takes_precedence PASSED [ 80%]
tests/test_doorbell.py::test_doorbell_detail_battery_thresholds_75_50_25 PASSED [ 80%]
tests/test_doorbell.py::test_doorbell_detail_battery_level_none_when_no_sig</pre>

python314Packages.yalexs
<pre>  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=23, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=24, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=25, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=27, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=28, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=26, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback</pre>
