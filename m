From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyobjc-core: 11.1 -> 13.1
Date: Thu, 08 Oct 2026 10:37:34 +0000
Message-ID: <571501.c6058023006@nixpkgs.nixlore.dev>
In-Reply-To: <571501@nixpkgs.nixlore.dev>
References: <571501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571501#issuecomment-6058023006
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571501`
Commit: `3c71b414a16ca288362d866868397d32dbee760b`

---
### `aarch64-darwin`

  ❌ 10 packages failed to build:

- esphome
- manim
- git-sim
- manim-slides
- printrun
- python313Packages.manim
- python313Packages.manimgl
- esphome-device-builder
- python314Packages.manim
- python314Packages.manimgl

  ✅ 179 packages built:

- daktari
- dvr-scan
- aw-watcher-afk
- bitwarden-menu
- ble-serial
- idasen
- btrpa-scan
- lxmf
- meshcore-cli
- nomadnet
- mouser
- pokete
- plover (plover_5)
- python313Packages.adax-local
- python313Packages.aioacaia
- python313Packages.airthings-ble
- python313Packages.aranet4
- python313Packages.audio-hotplug
- python313Packages.automower-ble
- python313Packages.avea
- python313Packages.besen
- python313Packages.bleak
- python313Packages.ble-serial
- python313Packages.bleak-retry-connector
- python313Packages.cometblue-lite
- python313Packages.bless
- python313Packages.eufylife-ble-client
- python313Packages.eurotronic-cometblue-ha
- python313Packages.aiohomekit
- python313Packages.fjaraskupan
- python313Packages.eq3btsmart
- python313Packages.govee-led-wez
- python313Packages.hueble
- python313Packages.idasen
- python313Packages.gardena-bluetooth
- python313Packages.iseo-argo-ble
- python313Packages.ld2410-ble
- python313Packages.idasen-ha
- python313Packages.led-ble
- python313Packages.lxst
- python313Packages.matter-ble-proxy
- python313Packages.medcom-ble
- python313Packages.melnor-bluetooth
- python313Packages.meshcore
- python313Packages.lxmf
- python313Packages.meshcore-cli
- python313Packages.motionblindsble
- python313Packages.nomadnet
- python313Packages.nrf-ota
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-combo
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.py-dormakaba-dkey
- python313Packages.py-improv-ble-client
- python313Packages.pyacaia-async
- python313Packages.pycasperglow
- python313Packages.py-opendisplay
- python313Packages.pycycling
- python313Packages.pykulersky
- python313Packages.pymicrobot
- python313Packages.pyobjc-core
- picard
- python313Packages.pyobjc-framework-ApplicationServices
- python313Packages.pyobjc-framework-Cocoa
- python313Packages.pyobjc-framework-CoreAudio
- python313Packages.pyobjc-framework-CoreBluetooth
- python313Packages.pynput
- python313Packages.pyobjc-framework-CoreText
- python313Packages.pyobjc-framework-Quartz
- python313Packages.pyobjc-framework-Security
- python313Packages.pyobjc-framework-libdispatch
- python313Packages.pyobjc-framework-WebKit
- python313Packages.pylamarzocco
- python313Packages.pystray
- python313Packages.pyswitchmate
- python313Packages.rns
- python313Packages.pywinbox
- python313Packages.pyprobeplus
- python313Packages.rumps
- python313Packages.screeninfo
- python313Packages.silabs-ble-ota
- python313Packages.specialized-turbo
- python313Packages.smpclient
- python313Packages.pyoprf
- python313Packages.togrill-bluetooth
- python313Packages.victron-ble
- python314Packages.adax-local
- python314Packages.aioacaia
- python313Packages.yalexs-ble
- python314Packages.airthings-ble
- python314Packages.aranet4
- python314Packages.aiohomekit
- python313Packages.tesla-fleet-api
- python314Packages.audio-hotplug
- python314Packages.automower-ble
- python314Packages.avea
- python314Packages.bleak-retry-connector
- python314Packages.bleak
- python314Packages.ble-serial
- python314Packages.cometblue-lite
- python314Packages.bless
- python314Packages.eufylife-ble-client
- python314Packages.eurotronic-cometblue-ha
- python314Packages.fjaraskupan
- python314Packages.besen
- python314Packages.gardena-bluetooth
- python314Packages.eq3btsmart
- python314Packages.govee-led-wez
- python314Packages.hueble
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.iseo-argo-ble
- python314Packages.ld2410-ble
- python314Packages.led-ble
- python314Packages.matter-ble-proxy
- python314Packages.lxmf
- python314Packages.medcom-ble
- python314Packages.melnor-bluetooth
- python314Packages.meshcore
- python314Packages.lxst
- python314Packages.meshcore-cli
- python314Packages.motionblindsble
- python314Packages.nrf-ota
- python314Packages.nomadnet
- python314Packages.plover-combo
- python314Packages.plover-last-translation
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.py-dormakaba-dkey
- python314Packages.plover-stitching
- python314Packages.py-improv-ble-client
- python314Packages.pyacaia-async
- python314Packages.pycasperglow
- python314Packages.pycycling
- python314Packages.py-opendisplay
- python314Packages.pykulersky
- python314Packages.pymicrobot
- python314Packages.pynput
- python314Packages.pyobjc-framework-ApplicationServices
- python314Packages.pyobjc-core
- python314Packages.pylamarzocco
- python314Packages.pyobjc-framework-CoreAudio
- python314Packages.pyobjc-framework-Cocoa
- python314Packages.pyobjc-framework-CoreBluetooth
- python314Packages.pyobjc-framework-Quartz
- python314Packages.pyobjc-framework-CoreText
- python314Packages.pyobjc-framework-Security
- python314Packages.pyobjc-framework-WebKit
- python314Packages.pyobjc-framework-libdispatch
- python314Packages.pyprobeplus
- python314Packages.pystray
- python314Packages.pyoprf
- python314Packages.pyswitchmate
- python314Packages.pywinbox
- python314Packages.rns
- python314Packages.rumps
- python314Packages.screeninfo
- python314Packages.silabs-ble-ota
- python314Packages.specialized-turbo
- python314Packages.smpclient
- python314Packages.togrill-bluetooth
- python314Packages.victron-ble
- python314Packages.tesla-fleet-api
- python314Packages.yalexs-ble
- rnmon
- rnsapi
- reticulated
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- smpmgr
- sideband
- rns
- trezorctl

---

esphome
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_happy_eyeballs.py::test_falls_back_to_working_address - AssertionError: assert (&#x27;192.0.2.1&#x27;, 9) == (&#x27;127.0.0.1&#x27;, 53957)

  At index 0 diff: &#x27;192.0.2.1&#x27; != &#x27;127.0.0.1&#x27;

  Full diff:
    (
  -     &#x27;127.0.0.1&#x27;,
  ?        -   ^
  +     &#x27;192.0.2.1&#x27;,
  ?       +    ^
  -     53957,
  ?     -- --
  +     9,
    )
= 1 failed, 5454 passed, 14 skipped, 17 deselected, 39 warnings in 227.28s (0:03:47) =</pre>
