From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.1 -> 10.2.2
Date: Thu, 19 Mar 2026 10:16:38 +0000
Message-ID: <501233.c4089094519@nixpkgs.nixlore.dev>
In-Reply-To: <501233@nixpkgs.nixlore.dev>
References: <501233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501233#issuecomment-4089094519
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501233`
Commit: `1659d73b4cac36a857f1017c336e67aaff00702c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 220 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- gnome-boxes
- goldboot
- guestfs-tools
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lima-full
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- nemu
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nixpkgs-manual
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.qemu
- python313Packages.qemu.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.cot
- python314Packages.cot.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qemu
- python314Packages.qemu.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- qemu
- qemu-python-utils
- qemu-python-utils.dist
- qemu-user
- qemu-user.debug
- qemu-utils
- qemu-utils.debug
- qemu-utils.doc
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- solo5
- solo5.debug
- tests.cross.mbuffer
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vagrant
- virt-v2v
- vmctl
- youtrack
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre>
==============
Worker Balance
==============
 - Worker 0 (25 tests) =&gt; 0:00:00.628511
 - Worker 1 (25 tests) =&gt; 0:00:00.557885
 - Worker 2 (25 tests) =&gt; 0:00:01.660866
 - Worker 3 (25 tests) =&gt; 0:00:00.742431
 - Worker 4 (25 tests) =&gt; 0:00:00.704539
 - Worker 5 (25 tests) =&gt; 0:00:00.807439
 - Worker 6 (25 tests) =&gt; 0:00:00.709947
 - Worker 7 (25 tests) =&gt; 0:00:00.235401
 - Worker 8 (25 tests) =&gt; 0:00:00.772802
 - Worker 9 (25 tests) =&gt; 0:00:00.652079
 - Worker 10 (25 tests) =&gt; 0:00:00.686490
 - Worker 11 (25 tests) =&gt; 0:00:00.589086
 - Worker 12 (25 tests) =&gt; 0:00:00.571517
 - Worker 13 (25 tests) =&gt; 0:00:00.671409
 - Worker 14 (24 tests) =&gt; 0:00:00.508902
 - Worker 15 (24 tests) =&gt; 0:00:00.668044</pre>
