From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.0 -> 10.2.1
Date: Sun, 15 Feb 2026 07:34:36 +0000
Message-ID: <490229.c3903554277@nixpkgs.nixlore.dev>
In-Reply-To: <490229@nixpkgs.nixlore.dev>
References: <490229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490229#issuecomment-3903554277
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490229`
Commit: [`c7e66d558d185948dde22baaed12f31d55978396`](https://github.com/NixOS/nixpkgs/commit/c7e66d558d185948dde22baaed12f31d55978396) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7e66d558d185948dde22baaed12f31d55978396..pull/490229/head))
Merge: [`09845826a2452461e61735f72768c837bf555e48`](https://github.com/NixOS/nixpkgs/commit/09845826a2452461e61735f72768c837bf555e48)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/22024622424

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 214 packages built:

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
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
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
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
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
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

python314Packages.python-heatclient
<pre>

======
Totals
======
Ran: 911 tests in 13.4640 sec.
 - Passed: 881
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 30
Sum of execute time for each test: 44.2084 sec.

==============
Worker Balance
==============
 - Worker 0 (228 tests) =&gt; 0:00:10.197844
 - Worker 1 (228 tests) =&gt; 0:00:13.464020
 - Worker 2 (228 tests) =&gt; 0:00:10.653064
 - Worker 3 (227 tests) =&gt; 0:00:10.605334</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- nixosTests.simple
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 197 packages built:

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
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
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
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- rkboot
- vagrant
- vmctl
- zpool-auto-expand-partitions

---

Error logs: `aarch64-linux`

python314Packages.python-heatclient
<pre>

======
Totals
======
Ran: 911 tests in 5.4584 sec.
 - Passed: 881
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 30
Sum of execute time for each test: 18.5760 sec.

==============
Worker Balance
==============
 - Worker 0 (228 tests) =&gt; 0:00:04.683914
 - Worker 1 (228 tests) =&gt; 0:00:05.447557
 - Worker 2 (228 tests) =&gt; 0:00:04.296863
 - Worker 3 (227 tests) =&gt; 0:00:04.844519</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- fdroidserver
- fdroidserver.dist
- mgmt
- nixosTests.simple
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- qemu-python-utils
- qemu-python-utils.dist
- virt-manager

  :white_check_mark: 175 packages built:

- OVMFFull
- OVMFFull.fd
- appvm
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- goldboot
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- prometheus-libvirt-exporter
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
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
- qemu-utils
- qemu-utils.doc
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- virt-viewer

---

Error logs: `x86_64-darwin`

mgmt
<pre>Generating: parser...
Generating: interpolation...
Generating: wasm...
Generating: funcs...
Building subPackage ./.
# github.com/google/nftables/xt
vendor/github.com/google/nftables/xt/info.go:51:18: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:56:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:62:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/info.go:72:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:77:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:83:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:36:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:38:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:52:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:54:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:54:12: too many errors
# github.com/purpleidea/mgmt/util/password
util/password/password.go:58:27: undefined: unix.TCGETS
util/password/password.go:59:27: undefined: unix.TCSETS</pre>

python313Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/595s2s8l5vda7n0h16mbviy01czyi82h-python3.13-libvirt-11.7.0/lib
checking for references to /nix/build/nix-6033-4290622270/ in /nix/store/zpamq3sapqn0ack30xvsdwvcqafpflfj-python3.13-libvirt-11.7.0-dist...
patching script interpreter paths in /nix/store/zpamq3sapqn0ack30xvsdwvcqafpflfj-python3.13-libvirt-11.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8595038720:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen(&#x27;/private/etc/ssl/openssl.cnf&#x27;, &#x27;rb&#x27;)
8595038720:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8595038720:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python314Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/rxris26qjy0p41ly3s1baacqgp3qy4bl-python3.14-libvirt-11.7.0/lib
checking for references to /nix/build/nix-6033-4290622273/ in /nix/store/ypissd80m0i8nghi98x7b2k5yrdwxbza-python3.14-libvirt-11.7.0-dist...
patching script interpreter paths in /nix/store/ypissd80m0i8nghi98x7b2k5yrdwxbza-python3.14-libvirt-11.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8668709376:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen(&#x27;/private/etc/ssl/openssl.cnf&#x27;, &#x27;rb&#x27;)
8668709376:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8668709376:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python314Packages.python-heatclient
<pre>

======
Totals
======
Ran: 911 tests in 27.4212 sec.
 - Passed: 881
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 30
Sum of execute time for each test: 68.6648 sec.

==============
Worker Balance
==============
 - Worker 0 (304 tests) =&gt; 0:00:20.801188
 - Worker 1 (304 tests) =&gt; 0:00:27.378661
 - Worker 2 (303 tests) =&gt; 0:00:21.384431</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/4lfs1fsg6vjjlq8lpmghxp16lwsyccn5-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/4lfs1fsg6vjjlq8lpmghxp16lwsyccn5-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/4lfs1fsg6vjjlq8lpmghxp16lwsyccn5-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/fdbah81qdihsy6bx1i3isma16i6h759z-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 17 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- fdroidserver
- fdroidserver.dist
- mgmt
- nixosTests.simple
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- qemu-python-utils
- qemu-python-utils.dist
- qemu_full
- qemu_full.doc
- virt-manager

  :white_check_mark: 173 packages built:

- appvm
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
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
- qemu-utils
- qemu-utils.doc
- qemu.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- virt-viewer

---

Error logs: `aarch64-darwin`

mgmt
<pre>Generating: parser...
Generating: interpolation...
Generating: wasm...
Generating: funcs...
Building subPackage ./.
# github.com/google/nftables/xt
vendor/github.com/google/nftables/xt/info.go:51:18: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:56:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:62:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/info.go:72:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:77:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:83:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:36:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:38:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:52:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:54:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:54:12: too many errors
# github.com/purpleidea/mgmt/util/password
util/password/password.go:58:27: undefined: unix.TCGETS
util/password/password.go:59:27: undefined: unix.TCSETS</pre>

python313Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/w23jkjkr28djzalm1pidhiv2szcwvm1l-python3.13-libvirt-11.7.0/lib
checking for references to /nix/build/nix-7126-2294324598/ in /nix/store/60dxi5cbvrfcanq8qqnr0nilyyyr8rxv-python3.13-libvirt-11.7.0-dist...
patching script interpreter paths in /nix/store/60dxi5cbvrfcanq8qqnr0nilyyyr8rxv-python3.13-libvirt-11.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8400380480:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen(&#x27;/private/etc/ssl/openssl.cnf&#x27;, &#x27;rb&#x27;)
8400380480:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8400380480:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python314Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/59yr0z690n3iiqmljky297d074gbpli4-python3.14-libvirt-11.7.0/lib
checking for references to /nix/build/nix-7126-2294324630/ in /nix/store/92382m7vvd1mvyplm19yz5jbbizzcz5h-python3.14-libvirt-11.7.0-dist...
patching script interpreter paths in /nix/store/92382m7vvd1mvyplm19yz5jbbizzcz5h-python3.14-libvirt-11.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8400380480:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen(&#x27;/private/etc/ssl/openssl.cnf&#x27;, &#x27;rb&#x27;)
8400380480:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8400380480:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python314Packages.python-heatclient
<pre>

======
Totals
======
Ran: 911 tests in 14.2549 sec.
 - Passed: 881
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 30
Sum of execute time for each test: 36.6720 sec.

==============
Worker Balance
==============
 - Worker 0 (304 tests) =&gt; 0:00:11.442034
 - Worker 1 (304 tests) =&gt; 0:00:14.200557
 - Worker 2 (303 tests) =&gt; 0:00:11.757923</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/ywdaiy4j20zi897qmmhhc6hq6arp82gp-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/ywdaiy4j20zi897qmmhhc6hq6arp82gp-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/ywdaiy4j20zi897qmmhhc6hq6arp82gp-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/pj27naja51q7m2kmklxw9y2wimlrxqk7-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>
