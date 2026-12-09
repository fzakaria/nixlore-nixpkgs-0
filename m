From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 1.1.0 -> 1.3.0
Date: Wed, 09 Dec 2026 11:55:34 +0000
Message-ID: <597832.c7550167522@nixpkgs.nixlore.dev>
In-Reply-To: <597832@nixpkgs.nixlore.dev>
References: <597832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597832#issuecomment-7550167522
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

- aw-notify
- btrpa-scan
- home-assistant-custom-components.sensi
- appdaemon
- gdbgui
- home-assistant-custom-components.homewhiz
- maestral
- nixos-test-driver
- ouster-cli
- faraday-agent-dispatcher
- matrix-zulip-bridge
- onionshare
- python313Packages.bidict
- python313Packages.aioaudiobookshelf
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- powerhub
- maestral-gui
- python313Packages.aioambient
- python313Packages.biosppy
- python313Packages.item-synchronizer
- activitywatch
- python313Packages.bumps
- onionshare-gui
- python313Packages.locust-cloud
- python313Packages.python-socketio
- python313Packages.ouster-sdk
- python313Packages.rosbags
- python313Packages.gekitchen
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.locust
- python313Packages.nicegui
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.nicegui-highcharts
- python314Packages.biosppy
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python313Packages.pyaxencoapi
- python313Packages.sasmodels
- python314Packages.aioambient
- python314Packages.gehomesdk
- python314Packages.gekitchen
- python314Packages.locust-cloud
- python314Packages.item-synchronizer
- python314Packages.nicegui
- python314Packages.maestral
- python314Packages.nicegui-highcharts
- python314Packages.python-socketio
- python314Packages.bumps
- python314Packages.rosbags
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python313Packages.tagoio-sdk
- python313Packages.yalexs
- python314Packages.yalexs
- python313Packages.maestral
- python314Packages.pyaxencoapi
- python314Packages.locust
- python314Packages.ouster-sdk
- shelfmark
- python313Packages.reflex
- python314Packages.reflex
- romm
- sasview
- owocr
- ty
- vscode-extensions.astral-sh.ty
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.myneomitis
- ttnn-visualizer
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- angr-management
- nixosTests.simple-container
- music-assistant

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 84 packages built:

- python313Packages.bidict
- python313Packages.aioaudiobookshelf
- python313Packages.aioambient
- btrpa-scan
- home-assistant-custom-components.homewhiz
- nixos-test-driver
- aw-notify
- maestral
- gdbgui
- home-assistant-custom-components.sensi
- onionshare
- ouster-cli
- matrix-zulip-bridge
- powerhub
- appdaemon
- faraday-agent-dispatcher
- onionshare-gui
- maestral-gui
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.biosppy
- python313Packages.gehomesdk
- python313Packages.nicegui
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.nicegui-highcharts
- python313Packages.rosbags
- python313Packages.locust-cloud
- python313Packages.locust
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.ouster-sdk
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.tagoio-sdk
- python313Packages.maestral
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python313Packages.item-synchronizer
- python314Packages.bumps
- python314Packages.gehomesdk
- python314Packages.biosppy
- python313Packages.bumps
- python313Packages.sasmodels
- python314Packages.item-synchronizer
- python314Packages.maestral
- python314Packages.locust-cloud
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- activitywatch
- python314Packages.rosbags
- python314Packages.ouster-sdk
- python313Packages.yalexs
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python313Packages.gekitchen
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.yalexs
- python314Packages.tagoio-sdk
- python313Packages.reflex
- python314Packages.locust
- python314Packages.sasmodels
- python314Packages.gekitchen
- shelfmark
- python314Packages.reflex
- ty
- vscode-extensions.astral-sh.ty
- ttnn-visualizer
- romm
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.august
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.yale
- owocr
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- open-webui

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- python313Packages.desktop-notifier
- maestral
- python313Packages.maestral
- python314Packages.desktop-notifier
- python314Packages.maestral
- python313Packages.yalexs
- python314Packages.yalexs

  ✅ 62 packages built:

- aw-notify
- appdaemon
- btrpa-scan
- python313Packages.bidict
- matrix-zulip-bridge
- gdbgui
- python313Packages.aioambient
- python313Packages.declinate
- python313Packages.flask-socketio
- python313Packages.locust-cloud
- powerhub
- python313Packages.gehomesdk
- python313Packages.locust
- python313Packages.python-socketio
- python313Packages.aioaudiobookshelf
- python313Packages.pyaxencoapi
- python313Packages.item-synchronizer
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- nixos-test-driver
- python314Packages.bidict
- onionshare
- python314Packages.aioambient
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python314Packages.aioaudiobookshelf
- python313Packages.biosppy
- python314Packages.item-synchronizer
- python314Packages.gekitchen
- python314Packages.nicegui
- faraday-agent-dispatcher
- python314Packages.python-socketio
- python314Packages.locust-cloud
- python313Packages.gekitchen
- python314Packages.rosbags
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.pyaxencoapi
- python313Packages.rosbags
- python314Packages.ouster-sdk
- ty
- vscode-extensions.astral-sh.ty
- ouster-cli
- python314Packages.uptime-kuma-api
- python313Packages.ouster-sdk
- python314Packages.locust
- python314Packages.biosppy
- python314Packages.nicegui-highcharts
- shelfmark
- python314Packages.bumps
- python314Packages.sasmodels
- python313Packages.bumps
- python313Packages.sasmodels
- python314Packages.reflex
- python313Packages.reflex
- darwin.linux-builder
- darwin.linux-builder-x86_64
- open-webui

---

music-assistant
<pre>                # handling this.
                if issubclass(exc_type, exceptions.CancelledError):
&gt;                   raise TimeoutError from exc_val
E                   TimeoutError

/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/lib/python3.14/asyncio/timeouts.py:115: TimeoutError
------------------------------ Captured log call -------------------------------
WARNING  music_assistant:mass.py:790 Exception in task Task-560 - target: &lt;coroutine object PlayerController._fetch_palette at 0xffffb3e56440&gt;: &#x27;MagicMock&#x27; object can&#x27;t be awaited
=============================== warnings summary ===============================
tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
FAILED tests/controllers/streams/test_audio_buffer.py::test_seekable_no_eviction_after_eof - assert False
FAILED tests/controllers/players/test_player_grouping.py::TestGroupAndMemberLockOrder::test_an_announcement_and_a_group_command_do_not_lock_each_other_out - TimeoutError
====== 2 failed, 13862 passed, 10 skipped, 1 warning in 364.48s (0:06:04) ======</pre>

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
<pre>tests/manager/test_subscriber.py::test_setup_listeners_replaces_existing_interval PASSED [ 32%]
tests/test_activity.py::TestActivity::test_activity_action_states PASSED [ 33%]
tests/test_activity.py::TestActivity::test_activity_actions PASSED       [ 33%]
tests/test_activity.py::TestActivity::test_auto_lock_activity PASSED     [ 33%]
tests/test_activity.py::TestActivity::test_auto_unlock_activity PASSED   [ 33%]
tests/test_activity.py::TestActivity::test_autorelock_activity PASSED    [ 33%]
tests/test_activity.py::TestActivity::test_bluetooth_lock_activity PASSED [ 34%]
tests/test_activity.py::TestActivity::test_get_lock_button_pressed PASSED [ 34%]
tests/test_activity.py::TestActivity::test_homekey_unlock_activity_v4 PASSED [ 34%]
tests/test_activity.py::TestActivity::test_keypad_lock_activity PASSED   [ 34%]
tests/test_activity.py::TestActivity::test_lock_activity PASSED          [ 35%]
tests/test_activity.py::TestActivity::test_manual_lock_activity_v4 PASSED [ 35%]
tests/test_activity.py::TestActivity::test_manual_unlatch_activity_v4 PASSED [ 35%]
tests/test_activity.py::TestActivity::test_manual_unlock_activity_v4 PASSED [ 35%]
tests/test_activity.py::TestActivity::test_pin_unlock_activity PASSED    [ 35%]
tests/test_activity.py::TestActivity::test_pin_unlock_activity_with_image PASSED [ 36%]
tests/test_activity.py::TestActivity::test_remote_lock_activity PASSED   [ 36%]
tests/test_activity.py::TestActivity::test_remote_lock_activity_v4 PASSED [ 36%]
tests/test_activity.py::TestActivity::test_remote_unlatch_activity_v4 PASSED [ 36%]
tests/test_activity.py::TestActivity::te</pre>

python314Packages.yalexs
<pre>tests/manager/test_data.py::test_async_refresh_returns_when_shutdown PASSED [ 14%]
tests/manager/test_data.py::test_async_refresh_delegates_to_subscriptions PASSED [ 14%]
tests/manager/test_data.py::test_refresh_device_details_logs_and_continues_on_known_errors PASSED [ 14%]
tests/manager/test_data.py::test_refresh_camera_by_id_calls_update_for_doorbell PASSED [ 15%]
tests/manager/test_data.py::test_push_updates_connected_reflects_stream_state PASSED [ 15%]
tests/manager/test_data.py::test_refresh_device_detail_by_id_short_circuits_on_shutdown PASSED [ 15%]
tests/manager/test_data.py::test_refresh_device_detail_by_id_lock_path_restores_live_attrs PASSED [ 15%]
tests/manager/test_data.py::test_refresh_device_detail_by_id_lock_propagates_keypad_into_index PASSED [ 15%]
tests/manager/test_data.py::test_refresh_device_detail_by_id_doorbell_branch PASSED [ 16%]
tests/manager/test_data.py::test_refresh_device_detail_by_id_unknown_device_only_signals PASSED [ 16%]
tests/manager/test_data.py::test_async_update_device_detail_happy_path_stores_detail PASSED [ 16%]
tests/manager/test_data.py::test_async_update_device_detail_invokes_offline_key_hook PASSED [ 16%]
tests/manager/test_data.py::test_async_update_device_detail_returns_early_on_client_error PASSED [ 16%]
tests/manager/test_data.py::test_get_device_and_get_device_name_resolve_both_indexes PASSED [ 17%]
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_lock-async_lock_return_activities-args0-True] PASSED [ 17%]
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_unlock-async_unlock_return_activities-args1-True] PASSED [ 17%]
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_unlatch-async_unlatch_return_activities-args2-True] PASSED [ 17%]
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_lock_async-async_lock_async-args3-False] PASSED [ 18%]
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_unlock_async-async_unlock_async-args4-False] PASSED [ 18%]
tests/manager/test_data.py::test_sim</pre>
