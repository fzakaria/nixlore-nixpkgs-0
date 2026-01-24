From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.libusb-package: add platform darwin
Date: Sat, 24 Jan 2026 13:48:46 +0000
Message-ID: <483361.c3794664778@nixpkgs.nixlore.dev>
In-Reply-To: <483361@nixpkgs.nixlore.dev>
References: <483361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483361#issuecomment-3794664778
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483361`
Commit: [`5f0828e04235da4ea6bc53447a79ceafddb1b0d1`](https://github.com/NixOS/nixpkgs/commit/5f0828e04235da4ea6bc53447a79ceafddb1b0d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f0828e04235da4ea6bc53447a79ceafddb1b0d1..pull/483361/head))
Merge: [`dad747ffec168d183b44a3d7819b2db7c3027de6`](https://github.com/NixOS/nixpkgs/commit/dad747ffec168d183b44a3d7819b2db7c3027de6)

Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/21315946549

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 180 packages failed to build:

- ble-serial (python313Packages.ble-serial)
- ble-serial.dist (python313Packages.ble-serial.dist)
- esphome
- esphome.dist
- idasen (python313Packages.idasen)
- idasen.dist (python313Packages.idasen.dist)
- python313Packages.adax-local
- python313Packages.adax-local.dist
- python313Packages.aioacaia
- python313Packages.aioacaia.dist
- python313Packages.aiohomekit
- python313Packages.aiohomekit.dist
- python313Packages.airthings-ble
- python313Packages.airthings-ble.dist
- python313Packages.aranet4
- python313Packages.aranet4.dist
- python313Packages.automower-ble
- python313Packages.automower-ble.dist
- python313Packages.avea
- python313Packages.avea.dist
- python313Packages.bleak
- python313Packages.bleak-retry-connector
- python313Packages.bleak-retry-connector.dist
- python313Packages.bleak.dist
- python313Packages.bless
- python313Packages.bless.dist
- python313Packages.bumble
- python313Packages.bumble.dist
- python313Packages.cometblue-lite
- python313Packages.cometblue-lite.dist
- python313Packages.eq3btsmart
- python313Packages.eq3btsmart.dist
- python313Packages.eufylife-ble-client
- python313Packages.eufylife-ble-client.dist
- python313Packages.fjaraskupan
- python313Packages.fjaraskupan.dist
- python313Packages.gardena-bluetooth
- python313Packages.gardena-bluetooth.dist
- python313Packages.govee-led-wez
- python313Packages.govee-led-wez.dist
- python313Packages.hueble
- python313Packages.hueble.dist
- python313Packages.idasen-ha
- python313Packages.idasen-ha.dist
- python313Packages.ld2410-ble
- python313Packages.ld2410-ble.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.medcom-ble
- python313Packages.medcom-ble.dist
- python313Packages.melnor-bluetooth
- python313Packages.melnor-bluetooth.dist
- python313Packages.meshcore
- python313Packages.meshcore.dist
- python313Packages.motionblindsble
- python313Packages.motionblindsble.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.py-dormakaba-dkey
- python313Packages.py-dormakaba-dkey.dist
- python313Packages.py-improv-ble-client
- python313Packages.py-improv-ble-client.dist
- python313Packages.pyacaia-async
- python313Packages.pyacaia-async.dist
- python313Packages.pycycling
- python313Packages.pycycling.dist
- python313Packages.pykulersky
- python313Packages.pykulersky.dist
- python313Packages.pylamarzocco
- python313Packages.pylamarzocco.dist
- python313Packages.pymicrobot
- python313Packages.pymicrobot.dist
- python313Packages.pynecil
- python313Packages.pynecil.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.pyprobeplus
- python313Packages.pyprobeplus.dist
- python313Packages.pyswitchmate
- python313Packages.pyswitchmate.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.smpclient
- python313Packages.smpclient.dist
- python313Packages.tesla-fleet-api
- python313Packages.tesla-fleet-api.dist
- python313Packages.togrill-bluetooth
- python313Packages.togrill-bluetooth.dist
- python313Packages.yalexs-ble
- python313Packages.yalexs-ble.dist
- python314Packages.adax-local
- python314Packages.adax-local.dist
- python314Packages.aioacaia
- python314Packages.aioacaia.dist
- python314Packages.aiohomekit
- python314Packages.aiohomekit.dist
- python314Packages.airthings-ble
- python314Packages.airthings-ble.dist
- python314Packages.aranet4
- python314Packages.aranet4.dist
- python314Packages.automower-ble
- python314Packages.automower-ble.dist
- python314Packages.avea
- python314Packages.avea.dist
- python314Packages.ble-serial
- python314Packages.ble-serial.dist
- python314Packages.bleak
- python314Packages.bleak-retry-connector
- python314Packages.bleak-retry-connector.dist
- python314Packages.bleak.dist
- python314Packages.bless
- python314Packages.bless.dist
- python314Packages.bumble
- python314Packages.bumble.dist
- python314Packages.cometblue-lite
- python314Packages.cometblue-lite.dist
- python314Packages.eq3btsmart
- python314Packages.eq3btsmart.dist
- python314Packages.eufylife-ble-client
- python314Packages.eufylife-ble-client.dist
- python314Packages.fjaraskupan
- python314Packages.fjaraskupan.dist
- python314Packages.gardena-bluetooth
- python314Packages.gardena-bluetooth.dist
- python314Packages.govee-led-wez
- python314Packages.govee-led-wez.dist
- python314Packages.hueble
- python314Packages.hueble.dist
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.idasen-ha.dist
- python314Packages.idasen.dist
- python314Packages.ld2410-ble
- python314Packages.ld2410-ble.dist
- python314Packages.lxmf
- python314Packages.lxmf.dist
- python314Packages.medcom-ble
- python314Packages.medcom-ble.dist
- python314Packages.melnor-bluetooth
- python314Packages.melnor-bluetooth.dist
- python314Packages.meshcore
- python314Packages.meshcore.dist
- python314Packages.motionblindsble
- python314Packages.motionblindsble.dist
- python314Packages.nomadnet
- python314Packages.nomadnet.dist
- python314Packages.py-dormakaba-dkey
- python314Packages.py-dormakaba-dkey.dist
- python314Packages.py-improv-ble-client
- python314Packages.py-improv-ble-client.dist
- python314Packages.pyacaia-async
- python314Packages.pyacaia-async.dist
- python314Packages.pycycling
- python314Packages.pycycling.dist
- python314Packages.pykulersky
- python314Packages.pykulersky.dist
- python314Packages.pylamarzocco
- python314Packages.pylamarzocco.dist
- python314Packages.pymicrobot
- python314Packages.pymicrobot.dist
- python314Packages.pynecil
- python314Packages.pynecil.dist
- python314Packages.pyoprf
- python314Packages.pyoprf.dist
- python314Packages.pyprobeplus
- python314Packages.pyprobeplus.dist
- python314Packages.pyswitchmate
- python314Packages.pyswitchmate.dist
- python314Packages.rns
- python314Packages.rns.dist
- python314Packages.smpclient
- python314Packages.smpclient.dist
- python314Packages.tesla-fleet-api
- python314Packages.tesla-fleet-api.dist
- python314Packages.togrill-bluetooth
- python314Packages.togrill-bluetooth.dist
- python314Packages.yalexs-ble
- python314Packages.yalexs-ble.dist
- smpmgr
- smpmgr.dist

  :white_check_mark: 4 packages built:

- python313Packages.libusb-package
- python313Packages.libusb-package.dist
- python314Packages.libusb-package
- python314Packages.libusb-package.dist

---

Error logs: `x86_64-darwin`

python313Packages.bumble
<pre>  /nix/build/nix-6734-2006906778/source/tests/device_test.py:570: FutureWarning: Only for testing.
    await asyncio.wait_for(devices[1].accept_cis_request(cis_request), _TIMEOUT)

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-6734-2006906778/source/tests/hfp_test.py:527: DeprecationWarning: Use `cancel_on_event` instead.
    connections[1].abort_on(

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-6734-2006906778/source/bumble/device.py:2199: FutureWarning: Only for testing.
    return function(device, connection, *args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/transport_test.py::test_tcp_connection[127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_tcp_connection[::1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
FAILED tests/transport_test.py::test_udp_connection[127.0.0.1-2] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_udp_connection[::1-30] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_ws_connection[127.0.0.1-ws://127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_ws_connection[::1-ws://[::1]] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
= 6 failed, 835 passed, 3 skipped, 6 deselected, 22 warnings in 79.75s (0:01:19) =</pre>

python314Packages.bumble
<pre>  /nix/build/nix-6734-2006906779/source/tests/hfp_test.py:527: DeprecationWarning: Use `cancel_on_event` instead.
    connections[1].abort_on(

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-6734-2006906779/source/bumble/device.py:2199: FutureWarning: Only for testing.
    return function(device, connection, *args, **kwargs)

tests/import_test.py::test_app_imports
  /nix/store/h79ranyfbk7266ypkv626qb5praxvcvh-python3.14-libusb1-3.3.1/lib/python3.14/site-packages/usb1/_libusb1.py:1020: DeprecationWarning: Due to &#x27;_pack_&#x27;, the &#x27;libusb_control_setup&#x27; Structure will use memory layout compatible with MSVC (Windows). If this is intended, set _layout_ to &#x27;ms&#x27;. The implicit default is deprecated and slated to become an error in Python 3.19.
    class libusb_control_setup(Structure):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/transport_test.py::test_tcp_connection[127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_tcp_connection[::1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
FAILED tests/transport_test.py::test_udp_connection[127.0.0.1-2] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_udp_connection[::1-30] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_ws_connection[127.0.0.1-ws://127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_ws_connection[::1-ws://[::1]] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
===== 6 failed, 835 passed, 3 skipped, 6 deselected, 23 warnings in 44.13s =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 180 packages failed to build:

- ble-serial (python313Packages.ble-serial)
- ble-serial.dist (python313Packages.ble-serial.dist)
- esphome
- esphome.dist
- idasen (python313Packages.idasen)
- idasen.dist (python313Packages.idasen.dist)
- python313Packages.adax-local
- python313Packages.adax-local.dist
- python313Packages.aioacaia
- python313Packages.aioacaia.dist
- python313Packages.aiohomekit
- python313Packages.aiohomekit.dist
- python313Packages.airthings-ble
- python313Packages.airthings-ble.dist
- python313Packages.aranet4
- python313Packages.aranet4.dist
- python313Packages.automower-ble
- python313Packages.automower-ble.dist
- python313Packages.avea
- python313Packages.avea.dist
- python313Packages.bleak
- python313Packages.bleak-retry-connector
- python313Packages.bleak-retry-connector.dist
- python313Packages.bleak.dist
- python313Packages.bless
- python313Packages.bless.dist
- python313Packages.bumble
- python313Packages.bumble.dist
- python313Packages.cometblue-lite
- python313Packages.cometblue-lite.dist
- python313Packages.eq3btsmart
- python313Packages.eq3btsmart.dist
- python313Packages.eufylife-ble-client
- python313Packages.eufylife-ble-client.dist
- python313Packages.fjaraskupan
- python313Packages.fjaraskupan.dist
- python313Packages.gardena-bluetooth
- python313Packages.gardena-bluetooth.dist
- python313Packages.govee-led-wez
- python313Packages.govee-led-wez.dist
- python313Packages.hueble
- python313Packages.hueble.dist
- python313Packages.idasen-ha
- python313Packages.idasen-ha.dist
- python313Packages.ld2410-ble
- python313Packages.ld2410-ble.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.medcom-ble
- python313Packages.medcom-ble.dist
- python313Packages.melnor-bluetooth
- python313Packages.melnor-bluetooth.dist
- python313Packages.meshcore
- python313Packages.meshcore.dist
- python313Packages.motionblindsble
- python313Packages.motionblindsble.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.py-dormakaba-dkey
- python313Packages.py-dormakaba-dkey.dist
- python313Packages.py-improv-ble-client
- python313Packages.py-improv-ble-client.dist
- python313Packages.pyacaia-async
- python313Packages.pyacaia-async.dist
- python313Packages.pycycling
- python313Packages.pycycling.dist
- python313Packages.pykulersky
- python313Packages.pykulersky.dist
- python313Packages.pylamarzocco
- python313Packages.pylamarzocco.dist
- python313Packages.pymicrobot
- python313Packages.pymicrobot.dist
- python313Packages.pynecil
- python313Packages.pynecil.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.pyprobeplus
- python313Packages.pyprobeplus.dist
- python313Packages.pyswitchmate
- python313Packages.pyswitchmate.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.smpclient
- python313Packages.smpclient.dist
- python313Packages.tesla-fleet-api
- python313Packages.tesla-fleet-api.dist
- python313Packages.togrill-bluetooth
- python313Packages.togrill-bluetooth.dist
- python313Packages.yalexs-ble
- python313Packages.yalexs-ble.dist
- python314Packages.adax-local
- python314Packages.adax-local.dist
- python314Packages.aioacaia
- python314Packages.aioacaia.dist
- python314Packages.aiohomekit
- python314Packages.aiohomekit.dist
- python314Packages.airthings-ble
- python314Packages.airthings-ble.dist
- python314Packages.aranet4
- python314Packages.aranet4.dist
- python314Packages.automower-ble
- python314Packages.automower-ble.dist
- python314Packages.avea
- python314Packages.avea.dist
- python314Packages.ble-serial
- python314Packages.ble-serial.dist
- python314Packages.bleak
- python314Packages.bleak-retry-connector
- python314Packages.bleak-retry-connector.dist
- python314Packages.bleak.dist
- python314Packages.bless
- python314Packages.bless.dist
- python314Packages.bumble
- python314Packages.bumble.dist
- python314Packages.cometblue-lite
- python314Packages.cometblue-lite.dist
- python314Packages.eq3btsmart
- python314Packages.eq3btsmart.dist
- python314Packages.eufylife-ble-client
- python314Packages.eufylife-ble-client.dist
- python314Packages.fjaraskupan
- python314Packages.fjaraskupan.dist
- python314Packages.gardena-bluetooth
- python314Packages.gardena-bluetooth.dist
- python314Packages.govee-led-wez
- python314Packages.govee-led-wez.dist
- python314Packages.hueble
- python314Packages.hueble.dist
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.idasen-ha.dist
- python314Packages.idasen.dist
- python314Packages.ld2410-ble
- python314Packages.ld2410-ble.dist
- python314Packages.lxmf
- python314Packages.lxmf.dist
- python314Packages.medcom-ble
- python314Packages.medcom-ble.dist
- python314Packages.melnor-bluetooth
- python314Packages.melnor-bluetooth.dist
- python314Packages.meshcore
- python314Packages.meshcore.dist
- python314Packages.motionblindsble
- python314Packages.motionblindsble.dist
- python314Packages.nomadnet
- python314Packages.nomadnet.dist
- python314Packages.py-dormakaba-dkey
- python314Packages.py-dormakaba-dkey.dist
- python314Packages.py-improv-ble-client
- python314Packages.py-improv-ble-client.dist
- python314Packages.pyacaia-async
- python314Packages.pyacaia-async.dist
- python314Packages.pycycling
- python314Packages.pycycling.dist
- python314Packages.pykulersky
- python314Packages.pykulersky.dist
- python314Packages.pylamarzocco
- python314Packages.pylamarzocco.dist
- python314Packages.pymicrobot
- python314Packages.pymicrobot.dist
- python314Packages.pynecil
- python314Packages.pynecil.dist
- python314Packages.pyoprf
- python314Packages.pyoprf.dist
- python314Packages.pyprobeplus
- python314Packages.pyprobeplus.dist
- python314Packages.pyswitchmate
- python314Packages.pyswitchmate.dist
- python314Packages.rns
- python314Packages.rns.dist
- python314Packages.smpclient
- python314Packages.smpclient.dist
- python314Packages.tesla-fleet-api
- python314Packages.tesla-fleet-api.dist
- python314Packages.togrill-bluetooth
- python314Packages.togrill-bluetooth.dist
- python314Packages.yalexs-ble
- python314Packages.yalexs-ble.dist
- smpmgr
- smpmgr.dist

  :white_check_mark: 4 packages built:

- python313Packages.libusb-package
- python313Packages.libusb-package.dist
- python314Packages.libusb-package
- python314Packages.libusb-package.dist

---

Error logs: `aarch64-darwin`

python313Packages.bumble
<pre>  /nix/build/nix-19436-1967615601/source/tests/device_test.py:570: FutureWarning: Only for testing.
    await asyncio.wait_for(devices[1].accept_cis_request(cis_request), _TIMEOUT)

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-19436-1967615601/source/tests/hfp_test.py:527: DeprecationWarning: Use `cancel_on_event` instead.
    connections[1].abort_on(

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-19436-1967615601/source/bumble/device.py:2199: FutureWarning: Only for testing.
    return function(device, connection, *args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/transport_test.py::test_tcp_connection[127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_tcp_connection[::1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
FAILED tests/transport_test.py::test_udp_connection[127.0.0.1-2] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_udp_connection[::1-30] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_ws_connection[127.0.0.1-ws://127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_ws_connection[::1-ws://[::1]] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
===== 6 failed, 835 passed, 3 skipped, 6 deselected, 22 warnings in 51.99s =====</pre>

python314Packages.bumble
<pre>  /nix/build/nix-19436-1967615602/source/tests/hfp_test.py:527: DeprecationWarning: Use `cancel_on_event` instead.
    connections[1].abort_on(

tests/hfp_test.py::test_sco_setup
  /nix/build/nix-19436-1967615602/source/bumble/device.py:2199: FutureWarning: Only for testing.
    return function(device, connection, *args, **kwargs)

tests/import_test.py::test_app_imports
  /nix/store/12dqffbd8i371ja9gjyav7mb0vmks8n4-python3.14-libusb1-3.3.1/lib/python3.14/site-packages/usb1/_libusb1.py:1020: DeprecationWarning: Due to &#x27;_pack_&#x27;, the &#x27;libusb_control_setup&#x27; Structure will use memory layout compatible with MSVC (Windows). If this is intended, set _layout_ to &#x27;ms&#x27;. The implicit default is deprecated and slated to become an error in Python 3.19.
    class libusb_control_setup(Structure):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/transport_test.py::test_tcp_connection[127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_tcp_connection[::1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
FAILED tests/transport_test.py::test_udp_connection[127.0.0.1-2] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_udp_connection[::1-30] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/transport_test.py::test_ws_connection[127.0.0.1-ws://127.0.0.1] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/transport_test.py::test_ws_connection[::1-ws://[::1]] - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
===== 6 failed, 835 passed, 3 skipped, 6 deselected, 23 warnings in 45.19s =====</pre>
