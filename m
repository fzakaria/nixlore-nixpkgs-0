From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyobjc-core: 11.1 -> 13.1
Date: Wed, 07 Oct 2026 22:46:12 +0000
Message-ID: <571501.c6048402150@nixpkgs.nixlore.dev>
In-Reply-To: <571501@nixpkgs.nixlore.dev>
References: <571501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571501#issuecomment-6048402150
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571501`
Commit: `048bca18cf1441fbf3aeef3433fbef78696794d3`

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- esphome-device-builder
- manim
- git-sim
- manim-slides
- printrun
- python313Packages.manim
- python313Packages.manimgl
- python314Packages.manim
- python314Packages.manimgl

  ✅ 180 packages built:

- aw-watcher-afk
- bitwarden-menu
- ble-serial
- btrpa-scan
- daktari
- dvr-scan
- esphome
- idasen
- lxmf
- meshcore-cli
- nomadnet
- mouser
- plover (plover_5)
- pokete
- python313Packages.adax-local
- python313Packages.aioacaia
- python313Packages.aiohomekit
- python313Packages.airthings-ble
- python313Packages.aranet4
- python313Packages.audio-hotplug
- python313Packages.automower-ble
- python313Packages.avea
- python313Packages.besen
- python313Packages.ble-serial
- python313Packages.bleak
- python313Packages.bleak-retry-connector
- python313Packages.bless
- python313Packages.cometblue-lite
- python313Packages.eq3btsmart
- python313Packages.eufylife-ble-client
- python313Packages.eurotronic-cometblue-ha
- python313Packages.fjaraskupan
- python313Packages.gardena-bluetooth
- python313Packages.govee-led-wez
- python313Packages.hueble
- python313Packages.idasen
- python313Packages.idasen-ha
- python313Packages.iseo-argo-ble
- python313Packages.ld2410-ble
- python313Packages.led-ble
- python313Packages.lxmf
- picard
- python313Packages.matter-ble-proxy
- python313Packages.medcom-ble
- python313Packages.melnor-bluetooth
- python313Packages.meshcore
- python313Packages.meshcore-cli
- python313Packages.motionblindsble
- python313Packages.nomadnet
- python313Packages.nrf-ota
- python313Packages.lxst
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-combo
- python313Packages.plover-dict-commands
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.plover-lapwing-aio
- python313Packages.py-improv-ble-client
- python313Packages.py-opendisplay
- python313Packages.pyacaia-async
- python313Packages.pycasperglow
- python313Packages.pycycling
- python313Packages.pykulersky
- python313Packages.pylamarzocco
- python313Packages.pymicrobot
- python313Packages.pynput
- python313Packages.pyobjc-core
- python313Packages.pyobjc-framework-ApplicationServices
- python313Packages.pyobjc-framework-Cocoa
- python313Packages.pyobjc-framework-CoreAudio
- python313Packages.pyobjc-framework-CoreBluetooth
- python313Packages.pyobjc-framework-CoreText
- python313Packages.pyobjc-framework-Quartz
- python313Packages.pyobjc-framework-Security
- python313Packages.pyobjc-framework-WebKit
- python313Packages.pyobjc-framework-libdispatch
- python313Packages.py-dormakaba-dkey
- python313Packages.pyprobeplus
- python313Packages.pystray
- python313Packages.pyswitchmate
- python313Packages.pyoprf
- python313Packages.rns
- python313Packages.pywinbox
- python313Packages.screeninfo
- python313Packages.silabs-ble-ota
- python313Packages.smpclient
- python313Packages.specialized-turbo
- python313Packages.tesla-fleet-api
- python313Packages.togrill-bluetooth
- python313Packages.victron-ble
- python313Packages.yalexs-ble
- python314Packages.adax-local
- python314Packages.aioacaia
- python314Packages.aiohomekit
- python314Packages.airthings-ble
- python314Packages.aranet4
- python314Packages.audio-hotplug
- python314Packages.automower-ble
- python314Packages.avea
- python314Packages.besen
- python314Packages.ble-serial
- python314Packages.bleak
- python314Packages.bleak-retry-connector
- python314Packages.bless
- python314Packages.cometblue-lite
- python314Packages.eq3btsmart
- python314Packages.eufylife-ble-client
- python314Packages.eurotronic-cometblue-ha
- python314Packages.fjaraskupan
- python314Packages.gardena-bluetooth
- python314Packages.govee-led-wez
- python314Packages.hueble
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.iseo-argo-ble
- python314Packages.ld2410-ble
- python314Packages.led-ble
- python314Packages.lxmf
- python314Packages.lxst
- python313Packages.rumps
- python314Packages.matter-ble-proxy
- python314Packages.medcom-ble
- python314Packages.meshcore
- python314Packages.meshcore-cli
- python314Packages.motionblindsble
- python314Packages.nomadnet
- python314Packages.nrf-ota
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-combo
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.py-dormakaba-dkey
- python314Packages.py-improv-ble-client
- python314Packages.py-opendisplay
- python314Packages.pyacaia-async
- python314Packages.pycasperglow
- python314Packages.melnor-bluetooth
- python314Packages.pykulersky
- python314Packages.pylamarzocco
- python314Packages.pymicrobot
- python314Packages.pynput
- python314Packages.pyobjc-core
- python314Packages.pyobjc-framework-ApplicationServices
- python314Packages.pyobjc-framework-Cocoa
- python314Packages.pyobjc-framework-CoreAudio
- python314Packages.pyobjc-framework-CoreBluetooth
- python314Packages.pyobjc-framework-CoreText
- python314Packages.pyobjc-framework-Quartz
- python314Packages.pyobjc-framework-Security
- python314Packages.pyobjc-framework-WebKit
- python314Packages.pyobjc-framework-libdispatch
- python314Packages.pyoprf
- python314Packages.pyprobeplus
- python314Packages.pystray
- python314Packages.pyswitchmate
- python314Packages.pywinbox
- python314Packages.rns
- python314Packages.rumps
- python314Packages.screeninfo
- python314Packages.silabs-ble-ota
- python314Packages.smpclient
- python314Packages.specialized-turbo
- python314Packages.pycycling
- python314Packages.tesla-fleet-api
- python314Packages.victron-ble
- python314Packages.yalexs-ble
- reticulated
- rnmon
- python314Packages.togrill-bluetooth
- rnsapi
- sideband
- smpmgr
- rns
- trezorctl

---

esphome-device-builder
<pre>~~~~~~~~~~~~~~~~~~~~~~~ Stack of &lt;unknown&gt; (6179254272) ~~~~~~~~~~~~~~~~~~~~~~~~
  File &quot;/nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages/execnet/gateway_base.py&quot;, line 411, in _perform_spawn
    reply.run()
  File &quot;/nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages/execnet/gateway_base.py&quot;, line 341, in run
    self._result = func(*args, **kwargs)
  File &quot;/nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages/execnet/gateway_base.py&quot;, line 1160, in _thread_receiver
    msg = Message.from_io(io)
  File &quot;/nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages/execnet/gateway_base.py&quot;, line 567, in from_io
    header = io.read(9)  # type 1, channel 4, payload 4
  File &quot;/nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages/execnet/gateway_base.py&quot;, line 534, in read
    data = self._read(numbytes - len(buf))
+++++++++++++++++++++++++++++++++++ Timeout ++++++++++++++++++++++++++++++++++++
=========================== short test summary info ============================
FAILED tests/helpers/test_standalone_import.py::test_helpers_import_standalone - Failed: Timeout (&gt;30.0s) from pytest-timeout.
FAILED tests/test_editor_controller.py::test_validate_yaml_cache_is_per_configuration - esphome_device_builder.controllers.editor.ValidatorUnavailableError: esphom...
FAILED tests/test_editor_controller.py::test_validate_yaml_stamps_last_used - esphome_device_builder.controllers.editor.ValidatorUnavailableError: esphom...
FAILED tests/test_editor_controller.py::test_invalidate_cache_drops_cached_result - esphome_device_builder.controllers.editor.ValidatorUnavailableError: esphom...
FAILED tests/test_editor_controller.py::test_invalidate_cache_clears_every_session - esphome_device_builder.controllers.editor.ValidatorUnavailableError: esphom...
FAILED tests/test_editor_controller.py::test_validate_yaml_inner_lock_recheck_coalesces_concurrent_calls - Failed: Timeout (&gt;30.0s) from pytest-timeout.
============ 6 failed, 8636 passed, 31 skipped in 167.66s (0:02:47) ============</pre>
