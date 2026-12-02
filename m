From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Wed, 02 Dec 2026 23:28:08 +0000
Message-ID: <596203.c7362034366@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#issuecomment-7362034366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596203`
Commit: `0e8d4f3a547047c0f2572d4bec12e6e7205fa5a5`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- angr-management
- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 88 packages built:

- appdaemon
- gdbgui
- home-assistant-custom-components.homewhiz
- aw-notify
- activitywatch
- matrix-zulip-bridge
- nixos-test-driver
- onionshare-gui
- onionshare
- ouster-cli
- faraday-agent-dispatcher
- btrpa-scan
- maestral
- powerhub
- changedetection-io
- python313Packages.aioambient
- python313Packages.bidict
- home-assistant-custom-components.sensi
- pgadmin4-desktopmode
- maestral-gui
- pgadmin4
- python313Packages.desktop-notifier
- python313Packages.declinate
- python313Packages.aioaudiobookshelf
- python313Packages.item-synchronizer
- owocr
- python313Packages.locust
- python313Packages.maestral
- python313Packages.gehomesdk
- python313Packages.flask-socketio
- python313Packages.nicegui
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.rosbags
- python313Packages.nicegui-highcharts
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.biosppy
- python313Packages.uptime-kuma-api
- python314Packages.aioambient
- python313Packages.yalexs
- python314Packages.bidict
- python313Packages.locust-cloud
- python314Packages.bumps
- python314Packages.aioaudiobookshelf
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.desktop-notifier
- python314Packages.gehomesdk
- python314Packages.item-synchronizer
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.gekitchen
- python313Packages.gekitchen
- python314Packages.maestral
- python314Packages.ouster-sdk
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.nicegui
- python314Packages.rosbags
- python314Packages.nicegui-highcharts
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- python314Packages.reflex
- python314Packages.biosppy
- shelfmark
- romm
- sasview
- tests.home-assistant-components.ambient_station
- python313Packages.sasmodels
- python313Packages.reflex
- music-assistant
- python314Packages.sasmodels
- tests.home-assistant-components.yale
- open-webui
- tests.home-assistant-components.ambient_network
- ty
- vscode-extensions.astral-sh.ty
- ttnn-visualizer
- tests.home-assistant-components.myneomitis
- python313Packages.bumps
- tests.home-assistant-components.august
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- angr-management
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 88 packages built:

- aw-notify
- home-assistant-custom-components.sensi
- btrpa-scan
- appdaemon
- faraday-agent-dispatcher
- matrix-zulip-bridge
- nixos-test-driver
- gdbgui
- onionshare
- home-assistant-custom-components.homewhiz
- maestral-gui
- ouster-cli
- changedetection-io
- activitywatch
- maestral
- powerhub
- onionshare-gui
- python313Packages.bidict
- python313Packages.aioambient
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.biosppy
- python313Packages.item-synchronizer
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.maestral
- python313Packages.nicegui-highcharts
- python313Packages.gehomesdk
- owocr
- python313Packages.ouster-sdk
- python313Packages.pyaxencoapi
- python313Packages.rosbags
- python313Packages.bumps
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.reflex
- python313Packages.gekitchen
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.tagoio-sdk
- python313Packages.nicegui
- python314Packages.locust
- python314Packages.locust-cloud
- python313Packages.python-socketio
- python314Packages.biosppy
- python314Packages.nicegui
- python314Packages.ouster-sdk
- python314Packages.gekitchen
- python314Packages.python-socketio
- python314Packages.pyaxencoapi
- python314Packages.rosbags
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.nicegui-highcharts
- python314Packages.yalexs
- python314Packages.maestral
- python313Packages.aioaudiobookshelf
- shelfmark
- python314Packages.item-synchronizer
- python313Packages.flask-socketio
- python313Packages.sasmodels
- romm
- python314Packages.bumps
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.myneomitis
- ttnn-visualizer
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.reflex
- tests.home-assistant-components.august
- music-assistant
- tests.home-assistant-components.yale
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
- open-webui

---
### `aarch64-darwin`

  ❌ 11 packages failed to build:

- aw-notify
- ouster-cli
- python313Packages.desktop-notifier
- maestral
- python313Packages.maestral
- python313Packages.ouster-sdk
- python313Packages.yalexs
- python314Packages.desktop-notifier
- python314Packages.maestral
- python314Packages.ouster-sdk
- python314Packages.yalexs

  ✅ 59 packages built:

- nixos-test-driver
- btrpa-scan
- powerhub
- appdaemon
- gdbgui
- python313Packages.bidict
- python313Packages.aioambient
- matrix-zulip-bridge
- python313Packages.aioaudiobookshelf
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- faraday-agent-dispatcher
- python313Packages.declinate
- python313Packages.gekitchen
- python313Packages.locust-cloud
- python313Packages.nicegui
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- changedetection-io
- pgadmin4
- python313Packages.item-synchronizer
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.nicegui-highcharts
- python313Packages.uptime-kuma-api
- python314Packages.aioambient
- python314Packages.bidict
- python314Packages.aioaudiobookshelf
- python313Packages.rosbags
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- onionshare
- python313Packages.bumps
- python314Packages.gekitchen
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python313Packages.locust
- python314Packages.python-socketio
- python314Packages.item-synchronizer
- pgadmin4-desktopmode
- python314Packages.pyaxencoapi
- python314Packages.rosbags
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.tagoio-sdk
- ty
- vscode-extensions.astral-sh.ty
- python313Packages.reflex
- shelfmark
- python314Packages.bumps
- python313Packages.biosppy
- python314Packages.biosppy
- python314Packages.reflex
- python314Packages.sasmodels
- python313Packages.sasmodels
- open-webui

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

Error logs: `aarch64-darwin`

ouster-cli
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
<pre>  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=21, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=22, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=23, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=25, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=26, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=24, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback</pre>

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
