From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Wed, 02 Dec 2026 08:37:13 +0000
Message-ID: <596203.c7339697227@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#issuecomment-7339697227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596203`
Commit: `20b6722f3d4f3b399467e85062cb1fbef55da0d7`

---
### `x86_64-linux`

  ❌ 21 packages failed to build:

- activitywatch
- home-assistant-custom-components.homewhiz
- maestral-gui
- onionshare-gui
- angr-management
- python313Packages.ouster-sdk
- sasview
- owocr
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- music-assistant
- tests.testers.lycheeLinkCheck.network
- open-webui

  ✅ 71 packages built:

- home-assistant-custom-components.sensi
- gdbgui
- aw-notify
- appdaemon
- faraday-agent-dispatcher
- btrpa-scan
- nixos-test-driver
- maestral
- onionshare
- powerhub
- python313Packages.bidict
- matrix-zulip-bridge
- python313Packages.declinate
- python313Packages.aioaudiobookshelf
- python313Packages.desktop-notifier
- python313Packages.bumps
- python313Packages.biosppy
- python313Packages.item-synchronizer
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.gehomesdk
- ouster-cli
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.rosbags
- python313Packages.flask-socketio
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.python-socketio
- python313Packages.pyaxencoapi
- python313Packages.uptime-kuma-api
- python314Packages.bidict
- python314Packages.aioambient
- python313Packages.yalexs
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.gekitchen
- python314Packages.gekitchen
- python314Packages.aioaudiobookshelf
- python314Packages.biosppy
- python314Packages.maestral
- python314Packages.item-synchronizer
- python313Packages.aioambient
- python314Packages.bumps
- python314Packages.nicegui
- python314Packages.python-socketio
- python314Packages.nicegui-highcharts
- python314Packages.rosbags
- python314Packages.locust-cloud
- python314Packages.locust
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python313Packages.maestral
- python314Packages.pyaxencoapi
- python314Packages.tagoio-sdk
- python314Packages.ouster-sdk
- changedetection-io
- python314Packages.sasmodels
- python313Packages.sasmodels
- python314Packages.yalexs
- pgadmin4-desktopmode
- pgadmin4
- shelfmark
- python314Packages.reflex
- romm
- python313Packages.reflex
- ttnn-visualizer
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-linux`

  ❌ 22 packages failed to build:

- matrix-zulip-bridge
- appdaemon
- activitywatch
- python313Packages.ouster-sdk
- ouster-cli
- onionshare-gui
- maestral-gui
- angr-management
- romm
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- nixosTests.simple-container
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- nixosTests.simple-vm
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

  ✅ 69 packages built:

- home-assistant-custom-components.sensi
- nixos-test-driver
- btrpa-scan
- gdbgui
- aw-notify
- home-assistant-custom-components.homewhiz
- python313Packages.bidict
- python313Packages.declinate
- python313Packages.desktop-notifier
- onionshare
- python313Packages.aioaudiobookshelf
- python313Packages.bumps
- python313Packages.flask-socketio
- python313Packages.locust-cloud
- python313Packages.biosppy
- powerhub
- python313Packages.aioambient
- python313Packages.item-synchronizer
- python313Packages.python-socketio
- python313Packages.rosbags
- python313Packages.gehomesdk
- python313Packages.ty
- python313Packages.pyaxencoapi
- python313Packages.yalexs
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.nicegui-highcharts
- python313Packages.nicegui
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.bumps
- faraday-agent-dispatcher
- python314Packages.gehomesdk
- python313Packages.tagoio-sdk
- python314Packages.declinate
- python313Packages.uptime-kuma-api
- python314Packages.biosppy
- python314Packages.nicegui-highcharts
- python314Packages.aioambient
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.item-synchronizer
- python313Packages.locust
- python314Packages.ty
- python314Packages.locust
- python314Packages.tagoio-sdk
- python314Packages.rosbags
- maestral
- python314Packages.ouster-sdk
- python314Packages.yalexs
- python314Packages.maestral
- python313Packages.sasmodels
- python314Packages.uptime-kuma-api
- python314Packages.sasmodels
- python313Packages.maestral
- shelfmark
- ty
- vscode-extensions.astral-sh.ty
- pgadmin4-desktopmode
- python313Packages.gekitchen
- pgadmin4
- python314Packages.reflex
- python314Packages.gekitchen
- ttnn-visualizer
- owocr
- python313Packages.reflex
- changedetection-io

---
### `aarch64-darwin`

  ❌ 17 packages failed to build:

- python313Packages.yalexs
- python313Packages.ouster-sdk
- python313Packages.desktop-notifier
- python314Packages.desktop-notifier
- aw-notify
- python314Packages.ouster-sdk
- ouster-cli
- maestral
- python314Packages.maestral
- python314Packages.yalexs
- python313Packages.maestral
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.reflex
- python314Packages.reflex
- changedetection-io
- open-webui

  ✅ 53 packages built:

- python313Packages.declinate
- python313Packages.bidict
- python313Packages.gehomesdk
- btrpa-scan
- powerhub
- python313Packages.aioambient
- python313Packages.locust-cloud
- python313Packages.python-socketio
- onionshare
- python313Packages.pyaxencoapi
- python313Packages.biosppy
- python313Packages.rosbags
- python313Packages.ty
- python313Packages.tagoio-sdk
- python313Packages.flask-socketio
- python313Packages.aioaudiobookshelf
- python313Packages.bumps
- python314Packages.bidict
- python313Packages.nicegui
- python314Packages.declinate
- gdbgui
- python314Packages.flask-socketio
- python313Packages.item-synchronizer
- python314Packages.gehomesdk
- appdaemon
- python314Packages.item-synchronizer
- python313Packages.nicegui-highcharts
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python313Packages.uptime-kuma-api
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.bumps
- python314Packages.ty
- python313Packages.locust
- python314Packages.rosbags
- ty
- python314Packages.locust-cloud
- python314Packages.biosppy
- vscode-extensions.astral-sh.ty
- python313Packages.sasmodels
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.uptime-kuma-api
- python314Packages.tagoio-sdk
- shelfmark
- python314Packages.locust
- faraday-agent-dispatcher
- python314Packages.sasmodels
- matrix-zulip-bridge
- python314Packages.gekitchen
- python313Packages.gekitchen
- nixos-test-driver

---

python313Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

---

python313Packages.ouster-sdk
<pre>            # test we got the expected number of files
            files = os.listdir(tmp_path)
            file_number_split = sys.platform.startswith(&quot;win&quot;)
            file_number_split |= (sys.version_info[0] == 3 and sys.version_info[1] == 14)
            if file_number_split:
                assert len(files) == num_files_weird
            else:
&gt;               assert len(files) == num_files
E               AssertionError: assert 2 == 3
E                +  where 2 = len([&#x27;test-1.bag&#x27;, &#x27;test.bag&#x27;])

tests/test_cli.py:579: AssertionError
----------------------------- Captured stdout call -----------------------------
Saving ROSBAG file at /build/pytest-of-nixbld/pytest-0/test_source_split_save_raw_arg2/test.bag
Splitting into /build/pytest-of-nixbld/pytest-0/test_source_split_save_raw_arg2/test-1.bag

----------------------------- Captured stderr call -----------------------------
[2026-12-02 01:09:15.700] [ouster::sdk::core] [debug] Issues encountered during metadata parsing:
[2026-12-02 01:09:15.700] [ouster::sdk::core] [debug] $.config_params.azimuth_window.*: Invalid metadata array, got 0 items, 0 matching items, was expecting 2 matching items
[2026-12-02 01:09:15.700] [ouster::sdk::core] [debug] $.config_params.lidar_frame</pre>

---

Error logs: `aarch64-darwin`

python313Packages.yalexs
<pre>tests/manager/test_data.py::test_async_setup_activity_stream_august_uses_pubnub_and_registers_devices PASSED [ 13%]
tests/manager/test_data.py::test_async_initial_sync_logs_unexpected_but_swallows_known_errors PASSED [ 13%]
tests/manager/test_data.py::test_async_stop_cancels_initial_sync_and_invokes_push_unsub PASSED [ 13%]
tests/manager/test_data.py::test_properties_doorbells_locks_and_get_device_detail PASSED [ 14%]
tests/manager/test_data.py::test_async_refresh_returns_when_shutdown PASSED [ 14%]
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
tests</pre>

python313Packages.ouster-sdk
<pre>copying src/cpp/_perception.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/_viz.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/common.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/common.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/eigen_dense.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/main.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/nb_func.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/cpp/ndarray_helpers.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp
copying src/ouster/cli/py.typed -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli
copying src/ouster/sdk/py.typed -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk
copying src/ouster/cli/plugins/sensor_replay_dockerfile -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins
creating build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/static
copying src/ouster/cli/plugins/static/styles.css -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/static
creating build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/templates
copying src/ouster/cli/plugins/templates/configuration.html -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/templates
copying src/ouster/cli/plugins/templates/dashboard.html -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/templates
copying src/ouster/cli/plugins/templates/diagnostics.html -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/templates
copying src/ouster/cli/plugins/templates/disclaimer.html -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/cli/plugins/templates
copying src/ouster/sdk/pcap/py.typed -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/pcap
copying src/ouster/sdk/map</pre>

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

python314Packages.ouster-sdk
<pre>        &quot;&quot;&quot;Create a UDP socket bound to localhost, optionally allowing reuse.&quot;&quot;&quot;
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        if allow_reuse:
            sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
            if hasattr(socket, &quot;SO_REUSEPORT&quot;):
                try:
                    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
                except OSError:
                    pass
&gt;       sock.bind((&quot;127.0.0.1&quot;, 0))
E       PermissionError: [Errno 1] Operation not permitted

tests/test_core.py:36: PermissionError
_____________________________ test_sensor_packet2 ______________________________

default_meta = &lt;ouster.sdk.client.SensorInfo OS-1-64 0 UNKNOWN 1024x10&gt;

    def test_sensor_packet2(default_meta: core.SensorInfo) -&gt; None:
        &quot;&quot;&quot;Check that the client will read single properly-sized IMU/LIDAR packet.&quot;&quot;&quot;
     </pre>

ouster-cli
<pre>[100%] Building CXX object CMakeFiles/_bindings.dir/src/cpp/_perception.cpp.o
[100%] Linking CXX shared module /nix/var/nix/builds/nix-29325-851169411/source/python/build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/_bindings.cpython-314-darwin.so
[100%] Built target _bindings
[100%] Generating ouster/sdk/_bindings/client.pyi, OUTPUT_DIR, /nix/var/nix/builds/nix-29325-851169411/source/python/src
[100%] Built target _bindings_stub
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/ouster
creating build/bdist.macosx-14.0-arm64/wheel/ouster/cli
creating build/bdist.macosx-14.0-arm64/wheel/ouster/cli/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/core/cli_args.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/core/util.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/core/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/core/borg.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/core
creating build/bdist.macosx-14.0-arm64/wheel/ouster/cli/plugins
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/plugins/read_pointcloud_color.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/plugins
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/plugins/source_save.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/cli/plugins
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/cli/plugins/sensor_replay_dockerfile -&gt; build/bdist.macosx</pre>

python314Packages.yalexs
<pre>tests/manager/test_data.py::test_async_setup_activity_stream_august_uses_pubnub_and_registers_devices PASSED [ 13%]
tests/manager/test_data.py::test_async_initial_sync_logs_unexpected_but_swallows_known_errors PASSED [ 13%]
tests/manager/test_data.py::test_async_stop_cancels_initial_sync_and_invokes_push_unsub PASSED [ 13%]
tests/manager/test_data.py::test_properties_doorbells_locks_and_get_device_detail PASSED [ 14%]
tests/manager/test_data.py::test_async_refresh_returns_when_shutdown PASSED [ 14%]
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
tests/manager/test_data.py::test_simple_lock_operations_delegate_to_api[async_unlock-async_unlock_return_</pre>
