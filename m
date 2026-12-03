From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Thu, 03 Dec 2026 20:21:58 +0000
Message-ID: <596203.c7391120265@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#issuecomment-7391120265
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596203`
Commit: `62cd32b79b19041bd8b070a3bcb65d0b7d176f23`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 90 packages built:

- home-assistant-custom-components.homewhiz
- appdaemon
- btrpa-scan
- aw-notify
- home-assistant-custom-components.sensi
- gdbgui
- activitywatch
- maestral
- nixos-test-driver
- maestral-gui
- onionshare
- matrix-zulip-bridge
- python313Packages.bidict
- powerhub
- faraday-agent-dispatcher
- python313Packages.declinate
- python313Packages.aioambient
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- ouster-cli
- python313Packages.desktop-notifier
- onionshare-gui
- python313Packages.item-synchronizer
- angr-management
- python313Packages.aioaudiobookshelf
- python313Packages.locust-cloud
- python313Packages.locust
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.ouster-sdk
- python313Packages.rosbags
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.maestral
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.tagoio-sdk
- python313Packages.yalexs
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.gekitchen
- python314Packages.item-synchronizer
- changedetection-io
- python314Packages.locust-cloud
- python314Packages.maestral
- python314Packages.gekitchen
- python314Packages.locust
- python314Packages.ouster-sdk
- python314Packages.nicegui
- python314Packages.python-socketio
- python314Packages.nicegui-highcharts
- python314Packages.rosbags
- python314Packages.pyaxencoapi
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- python314Packages.biosppy
- romm
- python313Packages.biosppy
- shelfmark
- pgadmin4
- pgadmin4-desktopmode
- python314Packages.bumps
- ty
- python314Packages.sasmodels
- python314Packages.reflex
- vscode-extensions.astral-sh.ty
- python313Packages.reflex
- python313Packages.bumps
- python313Packages.sasmodels
- ttnn-visualizer
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- owocr
- sasview
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.ambient_station
- music-assistant
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- tests.home-assistant-components.ambient_network
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- open-webui

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 89 packages built:

- aw-notify
- btrpa-scan
- home-assistant-custom-components.sensi
- matrix-zulip-bridge
- home-assistant-custom-components.homewhiz
- appdaemon
- gdbgui
- activitywatch
- nixos-test-driver
- maestral
- faraday-agent-dispatcher
- python313Packages.bidict
- onionshare
- maestral-gui
- python313Packages.desktop-notifier
- powerhub
- python313Packages.declinate
- python313Packages.aioaudiobookshelf
- ouster-cli
- python313Packages.flask-socketio
- python313Packages.locust-cloud
- python313Packages.gehomesdk
- python313Packages.aioambient
- python313Packages.item-synchronizer
- python313Packages.pyaxencoapi
- python313Packages.nicegui
- python313Packages.rosbags
- python313Packages.ouster-sdk
- python313Packages.ty
- python313Packages.nicegui-highcharts
- python313Packages.uptime-kuma-api
- python313Packages.locust
- python313Packages.yalexs
- python313Packages.tagoio-sdk
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.bidict
- python313Packages.python-socketio
- python314Packages.aioambient
- python314Packages.maestral
- python314Packages.nicegui
- python314Packages.locust
- python314Packages.item-synchronizer
- python314Packages.python-socketio
- python314Packages.aioaudiobookshelf
- python314Packages.rosbags
- python313Packages.maestral
- python314Packages.ouster-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.tagoio-sdk
- python314Packages.pyaxencoapi
- python314Packages.yalexs
- python314Packages.locust-cloud
- python314Packages.gehomesdk
- changedetection-io
- shelfmark
- python314Packages.nicegui-highcharts
- onionshare-gui
- python314Packages.gekitchen
- python313Packages.gekitchen
- angr-management
- romm
- python314Packages.bumps
- ty
- python314Packages.sasmodels
- python314Packages.biosppy
- vscode-extensions.astral-sh.ty
- pgadmin4
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station
- pgadmin4-desktopmode
- python314Packages.reflex
- ttnn-visualizer
- tests.home-assistant-components.myneomitis
- python313Packages.bumps
- python313Packages.sasmodels
- python313Packages.biosppy
- python313Packages.reflex
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- owocr
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-darwin`

  ❌ 8 packages failed to build:

- python313Packages.desktop-notifier
- aw-notify
- python313Packages.yalexs
- python313Packages.maestral
- python314Packages.desktop-notifier
- maestral
- python314Packages.maestral
- python314Packages.yalexs

  ✅ 62 packages built:

- python313Packages.declinate
- python313Packages.bidict
- python313Packages.gehomesdk
- python313Packages.aioambient
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.locust-cloud
- python313Packages.locust
- python313Packages.flask-socketio
- python313Packages.item-synchronizer
- python313Packages.ty
- python313Packages.aioaudiobookshelf
- python313Packages.rosbags
- python313Packages.tagoio-sdk
- python314Packages.bidict
- python313Packages.nicegui
- python314Packages.declinate
- python313Packages.uptime-kuma-api
- python314Packages.flask-socketio
- python314Packages.aioambient
- python313Packages.nicegui-highcharts
- python314Packages.gehomesdk
- powerhub
- python314Packages.locust-cloud
- python314Packages.locust
- python314Packages.aioaudiobookshelf
- python314Packages.python-socketio
- python314Packages.item-synchronizer
- appdaemon
- matrix-zulip-bridge
- python314Packages.pyaxencoapi
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.tagoio-sdk
- python314Packages.nicegui
- ty
- python314Packages.nicegui-highcharts
- python313Packages.ouster-sdk
- python314Packages.rosbags
- btrpa-scan
- faraday-agent-dispatcher
- python314Packages.gekitchen
- onionshare
- vscode-extensions.astral-sh.ty
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.gekitchen
- gdbgui
- shelfmark
- nixos-test-driver
- changedetection-io
- python314Packages.biosppy
- python314Packages.reflex
- python314Packages.bumps
- python314Packages.sasmodels
- python313Packages.biosppy
- python313Packages.bumps
- python313Packages.sasmodels
- python313Packages.reflex
- pgadmin4-desktopmode
- pgadmin4
- open-webui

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
<pre>        host: str, port: int, family: socket.AddressFamily
    ) -&gt; socket.socket:
        s = socket.socket(family, socket.SOCK_STREAM)
        if REUSE_ADDRESS:
            # Windows has different semantics for SO_REUSEADDR,
            # so don&#x27;t set it. Ref:
            # https://docs.microsoft.com/en-us/windows/win32/winsock/using-so-reuseaddr-and-so-exclusiveaddruse
            s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
&gt;       s.bind((host, port))
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/3kimggfxbg3gbmj139by285m5hli4c9z-python3.13-aiohttp-3.14.5/lib/python3.13/site-packages/aiohttp/test_utils.py:85: PermissionError
_________________ TestApiAsync.test_async_get_doorbell_detail __________________
/nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/lib/python3.13/asyncio/runners.py:119: in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/lib/python3.13/asyncio/base_events.py:726: in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
/nix/store/0vdk8x2qqng200</pre>

python314Packages.yalexs
<pre>tests/test_api_async.py::test_obscure_headers_each_secret_header_is_masked[x-august-api-key] PASSED [ 60%]
tests/test_api_async.py::test_obscure_headers_each_secret_header_is_masked[x-api-key] PASSED [ 60%]
tests/test_api_async.py::test_obscure_headers_multiple_secret_headers_masked PASSED [ 60%]
tests/test_api_async.py::test_obscure_headers_original_headers_not_mutated PASSED [ 61%]
tests/test_api_async.py::test_async_get_doorbells_returns_empty_when_unsupported PASSED [ 61%]
tests/test_api_async.py::test_async_get_alarms_returns_empty_when_unsupported PASSED [ 61%]
tests/test_api_async.py::test_async_get_alarm_devices_returns_empty_when_unsupported PASSED [ 61%]
tests/test_api_async.py::test_async_arm_alarm_returns_empty_dict_when_unsupported PASSED [ 61%]
tests/test_api_async.py::test_async_get_alarms_returns_alarms ERROR      [ 62%]
tests/test_api_async.py::test_async_get_alarm_devices_returns_devices ERROR [ 62%]
tests/test_api_async.py::test_async_arm_alarm_posts_state_and_returns_json ERROR [ 62%]
tests/test_api_async.py::test_async_wakeup_doorbell_returns_true ERROR   [ 62%]
tests/test_api_async.py::test_async_get_houses_returns_response ERROR    [ 63%]
tests/test_api_async.py::test_async_get_house_returns_dict ERROR         [ 63%]
tests/test_api_async.py::test_refresh_access_token_prefers_access_token_header ERROR [ 63%]
tests/test_api_async.py::test_refresh_access_token_falls_back_to_august_header ERROR [ 63%]
tests/test_api_async.py::test_async_add_websocket_subscription ERROR     [ 63%]
tests/test_api_async.py::test_async_get_websocket_subscriptions ERROR    [ 64%]
tests/test_api_async.py::test_async_remove_websocket_subscription ERROR  [ 64%]
t</pre>
