From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.10 -> 1.2.15
Date: Wed, 16 Sep 2026 13:23:37 +0000
Message-ID: <563745.c5698184269@nixpkgs.nixlore.dev>
In-Reply-To: <563745@nixpkgs.nixlore.dev>
References: <563745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563745#issuecomment-5698184269
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563745`
Commit: `2fcd3278d2be06204c881f1e9f7eb133d14a5de2`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 16 packages failed to build:

- inventree
- mistralclient
- neutronclient
- python313Packages.hg-git
- python313Packages.aodhclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.otcextensions
- openstackclient-full
- python313Packages.tempest
- python313Packages.python-troveclient
- python314Packages.hg-git
- python313Packages.silver-platter
- python314Packages.silver-platter
- troveclient

  ✅ 219 packages built:

- breezy
- git-dumper
- flatpak-builder
- dvc
- gaphor
- dvc-with-remotes
- bashate
- html5validator
- klaus (python314Packages.klaus)
- luarocks-packages-updater
- kolla
- jenkins-job-builder
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- glanceclient
- devpi-client
- netboxPlugins.netbox-security
- errbot
- netboxPlugins.netbox-documents
- nix-prefetch-bzr
- cabal2nix
- nix-prefetch-scripts
- nvchecker
- ironicclient
- nix-update-source
- errands
- gtg
- manilaclient
- pimsync
- netboxPlugins.netbox-attachments
- calendar-cli
- barbicanclient
- netboxPlugins.netbox-topology-views
- peering-manager
- haskellPackages.nvfetcher
- open-web-calendar
- heatclient
- python313Packages.debtcollector
- python313Packages.dulwich
- magnumclient
- nvfetcher
- hydra
- python313Packages.comet-ml
- python313Packages.gto
- python313Packages.hacking
- python313Packages.dvc-studio-client
- openstackclient
- python313Packages.keystoneauth1
- python313Packages.klaus
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.check-manifest
- python313Packages.openstackdocstheme
- python313Packages.openstacksdk
- python313Packages.jenkins-job-builder
- python313Packages.osc-lib
- python313Packages.dvclive
- python313Packages.nvchecker
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-concurrency
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.cometx
- python313Packages.oslo-metrics
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.pygerber
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-designateclient
- python313Packages.python-manilaclient
- python313Packages.osc-placement
- python313Packages.cliff
- python313Packages.pyghmi
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.breezy
- python313Packages.python-watcherclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.python-zaqarclient
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.simplekv
- python313Packages.python-octaviaclient
- python313Packages.python-magnumclient
- python313Packages.os-client-config
- poetryPlugins.poetry-plugin-up
- python313Packages.swh-model
- python313Packages.mmengine
- python313Packages.mmcv
- padne
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.cliff
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poeblix
- poetry
- python314Packages.dulwich
- python314Packages.caldav
- poetryPlugins.poetry-plugin-shell
- python314Packages.dvc-studio-client
- python314Packages.dvc
- python314Packages.gto
- python314Packages.dvc-hdfs
- python314Packages.hacking
- poetryPlugins.poetry-plugin-export
- python314Packages.debtcollector
- python314Packages.nvchecker
- python314Packages.openstackdocstheme
- python314Packages.jenkins-job-builder
- python313Packages.swh-core
- python314Packages.comet-ml
- python313Packages.swh-journal
- python313Packages.swh-auth
- python313Packages.swh-web-client
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-i18n
- python314Packages.oslo-db
- python313Packages.swh-objstorage
- python313Packages.swh-storage
- python313Packages.swh-export
- python314Packages.oslo-serialization
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.osc-lib
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.oslo-utils
- python314Packages.oslo-concurrency
- python314Packages.osc-placement
- python314Packages.osprofiler
- python313Packages.swh-scheduler
- python314Packages.pygerber
- python313Packages.swh-scanner
- python314Packages.python-jenkins
- python314Packages.dvclive
- python314Packages.oslo-log
- python314Packages.python-keystoneclient
- python314Packages.python-novaclient
- python314Packages.python-mistralclient
- python314Packages.python-ironicclient
- python314Packages.python-octaviaclient
- python313Packages.padne
- python314Packages.python-swiftclient
- python314Packages.python-zaqarclient
- python314Packages.python-watcherclient
- python314Packages.reno
- python313Packages.caldav
- python314Packages.scmrepo
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.python-zunclient
- python314Packages.oslo-metrics
- python314Packages.python-designateclient
- python314Packages.padne
- python314Packages.aodhclient
- python314Packages.python-cinderclient
- python314Packages.swh-model
- python314Packages.swh-core
- python314Packages.swh-objstorage
- python314Packages.cometx
- python314Packages.swh-journal
- poetryPlugins.poetry-audit-plugin
- python314Packages.python-manilaclient
- python314Packages.python-openstackclient
- python314Packages.otcextensions
- vcs2l
- python314Packages.python-magnumclient
- watchgha
- python314Packages.swh-auth
- xandikos
- python314Packages.python-troveclient
- python314Packages.swh-storage
- python314Packages.swh-export
- zunclient
- python314Packages.python-neutronclient
- python314Packages.python-heatclient
- python314Packages.swh-web-client
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- silver-platter
- python314Packages.swh-scanner
- watcherclient
- sigil
- swiftclient
- python314Packages.mmengine
- python314Packages.mmcv
- python314Packages.swh-scheduler
- swh
- python314Packages.tempest
- prowler
- reno

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 4 packages failed to build:

- python313Packages.hg-git
- python313Packages.silver-platter
- python314Packages.hg-git
- python314Packages.silver-platter

  ✅ 231 packages built:

- breezy
- git-dumper
- dvc
- inventree
- gaphor
- cabal2nix
- bashate
- flatpak-builder
- html5validator
- jenkins-job-builder
- dvc-with-remotes
- glanceclient
- haskellPackages.nvfetcher
- ironicclient
- heatclient
- errands
- calendar-cli
- barbicanclient
- devpi-client
- gtg
- errbot
- hydra
- manilaclient
- kolla
- mistralclient
- klaus (python314Packages.klaus)
- luarocks-packages-updater
- magnumclient
- netboxPlugins.netbox-bgp
- netbox (netbox_4_6)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-data-flows
- nix-prefetch-bzr
- nix-prefetch-scripts
- nvchecker
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-custom-objects
- neutronclient
- nvfetcher
- netboxPlugins.netbox-inventory
- nix-update-source
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-lifecycle
- pimsync
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-reorder-rack
- openstackclient
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- python313Packages.aodhclient
- peering-manager
- python313Packages.cliff
- python313Packages.debtcollector
- python313Packages.dulwich
- netboxPlugins.netbox-contract
- open-web-calendar
- netboxPlugins.netbox-attachments
- python313Packages.dvc-studio-client
- python313Packages.dvc
- python313Packages.gto
- python313Packages.hacking
- python313Packages.keystoneauth1
- python313Packages.klaus
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- openstackclient-full
- python313Packages.openstackdocstheme
- python313Packages.openstacksdk
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.oslo-concurrency
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-db
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.jenkins-job-builder
- python313Packages.osprofiler
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.pyghmi
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.oslo-metrics
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.python-troveclient
- python313Packages.os-client-config
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.scmrepo
- python313Packages.otcextensions
- python313Packages.nvchecker
- python313Packages.comet-ml
- python313Packages.swh-model
- python313Packages.swh-core
- python313Packages.swh-objstorage
- python313Packages.cometx
- python313Packages.tempest
- python313Packages.swh-journal
- python313Packages.caldav
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.cliff
- python314Packages.comet-ml
- poetryPlugins.poetry-plugin-export
- python314Packages.debtcollector
- python314Packages.dulwich
- python313Packages.swh-auth
- python313Packages.swh-web-client
- python314Packages.dvc-studio-client
- poetryPlugins.poetry-plugin-shell
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-migrate
- python314Packages.nvchecker
- python314Packages.openstackdocstheme
- python314Packages.caldav
- python314Packages.openstacksdk
- python314Packages.osc-placement
- poetry
- python314Packages.osc-lib
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-db
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.oslo-metrics
- python314Packages.dvc
- python314Packages.dvclive
- python314Packages.cometx
- python314Packages.pyghmi
- python314Packages.os-client-config
- python314Packages.python-cinderclient
- python313Packages.pygerber
- python314Packages.python-glanceclient
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.oslo-concurrency
- python314Packages.dvc-hdfs
- python314Packages.pygerber
- python314Packages.osprofiler
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-mistralclient
- python313Packages.swh-scanner
- python314Packages.python-swiftclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.reno
- python314Packages.aodhclient
- python314Packages.scmrepo
- python314Packages.mmengine
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.mmcv
- python314Packages.python-manilaclient
- python314Packages.python-openstackclient
- python314Packages.otcextensions
- python314Packages.python-watcherclient
- python314Packages.python-magnumclient
- python313Packages.swh-storage
- python313Packages.swh-export
- python313Packages.swh-scheduler
- python314Packages.python-heatclient
- poetryPlugins.poeblix
- python314Packages.tempest
- python314Packages.python-neutronclient
- silver-platter
- swiftclient
- troveclient
- vcs2l
- watcherclient
- watchgha
- xandikos
- python314Packages.python-troveclient
- python314Packages.simplekv
- poetryPlugins.poetry-audit-plugin
- python314Packages.swh-model
- python314Packages.swh-core
- python314Packages.swh-journal
- zunclient
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.swh-auth
- python314Packages.swh-web-client
- python314Packages.swh-scanner
- python314Packages.swh-export
- python314Packages.swh-scheduler
- swh
- sigil
- prowler
- padne
- python314Packages.padne
- python313Packages.padne
- reno

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 89 packages failed to build:

- glanceclient
- ironicclient
- heatclient
- barbicanclient
- manilaclient
- magnumclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- devpi-client
- netbox (netbox_4_6)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-reorder-rack
- python313Packages.aodhclient
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-security
- netboxPlugins.netbox-floorplan-plugin
- luarocks-packages-updater
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-data-flows
- python313Packages.keystoneauth1
- netboxPlugins.netbox-lists
- python313Packages.hg-git
- python313Packages.openstacksdk
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.os-client-config
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-octaviaclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- nvfetcher
- python313Packages.silver-platter
- python313Packages.otcextensions
- haskellPackages.nvfetcher
- python313Packages.python-troveclient
- python314Packages.hg-git
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.osc-lib
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-manilaclient
- python314Packages.python-barbicanclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.otcextensions
- python314Packages.python-novaclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.python-mistralclient
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- python314Packages.python-magnumclient
- python314Packages.python-heatclient
- python314Packages.python-troveclient
- python314Packages.silver-platter
- python314Packages.python-designateclient
- python314Packages.python-watcherclient
- python314Packages.python-cinderclient
- swiftclient
- python314Packages.osc-placement
- troveclient
- watcherclient
- python314Packages.python-neutronclient
- zunclient
- python314Packages.aodhclient
- prowler

  ✅ 123 packages built:

- bashate
- dvc
- jenkins-job-builder
- kolla
- git-dumper
- html5validator
- calendar-cli
- breezy
- dvc-with-remotes
- klaus (python314Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- pimsync
- nvchecker
- python313Packages.cliff
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.dvc
- python313Packages.gto
- python313Packages.hacking
- python313Packages.dvc-studio-client
- python313Packages.klaus
- python313Packages.dvc-hdfs
- python313Packages.jenkins-job-builder
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.dvclive
- python313Packages.pyghmi
- python313Packages.python-jenkins
- python313Packages.openstackdocstheme
- python313Packages.pygerber
- python313Packages.reno
- python313Packages.breezy
- python313Packages.scmrepo
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.check-manifest
- python313Packages.simplekv
- python313Packages.swh-model
- python313Packages.nvchecker
- python313Packages.tempest
- python313Packages.swh-web-client
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.cliff
- python313Packages.comet-ml
- python313Packages.swh-scanner
- python314Packages.debtcollector
- python314Packages.dulwich
- python313Packages.swh-journal
- cabal2nix
- python314Packages.dvc-studio-client
- python314Packages.caldav
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.dvc
- python314Packages.dvclive
- python314Packages.nvchecker
- python314Packages.openstackdocstheme
- python313Packages.caldav
- python314Packages.dvc-hdfs
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-context
- python313Packages.cometx
- python314Packages.oslo-i18n
- python314Packages.comet-ml
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.oslo-utils
- python313Packages.swh-storage
- python313Packages.swh-objstorage
- python313Packages.swh-scheduler
- python314Packages.pygerber
- python314Packages.mmengine
- python314Packages.mmcv
- python313Packages.swh-export
- python314Packages.pyghmi
- python314Packages.oslo-db
- python314Packages.python-jenkins
- python314Packages.oslo-serialization
- python314Packages.oslo-log
- python314Packages.osprofiler
- python314Packages.oslo-metrics
- python314Packages.scmrepo
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.cometx
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.tempest
- python314Packages.reno
- xandikos
- python314Packages.swh-web-client
- python314Packages.simplekv
- silver-platter
- vcs2l
- poetryPlugins.poeblix
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.swh-scheduler
- poetryPlugins.poetry-plugin-export
- python314Packages.swh-scanner
- watchgha
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-shell
- python314Packages.swh-export
- poetry
- poetryPlugins.poetry-plugin-migrate
- swh
- sigil
- poetryPlugins.poetry-audit-plugin
- reno

---

Error logs: `x86_64-linux`

inventree
<pre>======================================================================
FAIL: test_unassign_endpoint (plugin.base.barcodes.test_barcode.BarcodeAPITest.test_unassign_endpoint)
Test that the unassign endpoint works as expected.
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/backend/InvenTree/plugin/base/barcodes/test_barcode.py&quot;, line 245, in test_unassign_endpoint
    response = self.post(self.unassign_url, {k: 123}, expected_code=400)
  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 532, in post
    return self.query(url, self.client.post, expected_code=expected_code, **kwargs)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
AssertionError: 9.946805477142334 not less than or equal to 7.5

----------------------------------------------------------------------
Ran 737 tests in 243.927s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/wj1f56qky4pmjc7l0r6b6l7whnnw7hp6-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/zvr05yliqh6027jkqzw1lhzp9vlv2567-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/zvr05yliqh6027jkqzw1lhzp9vlv2567-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/zvr05yliqh6027jkqzw1lhzp9vlv2567-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.tempest
<pre> - Worker 44 (63 tests) =&gt; 0:00:19.213269
 - Worker 45 (36 tests) =&gt; 0:00:00.247877
 - Worker 46 (16 tests) =&gt; 0:00:18.242907
 - Worker 47 (59 tests) =&gt; 0:00:22.166342
 - Worker 48 (40 tests) =&gt; 0:00:01.128664
 - Worker 49 (44 tests) =&gt; 0:00:18.127125
 - Worker 50 (25 tests) =&gt; 0:00:00.040998
 - Worker 51 (25 tests) =&gt; 0:00:19.011486
 - Worker 52 (15 tests) =&gt; 0:00:18.426325
 - Worker 53 (32 tests) =&gt; 0:00:00.072646
 - Worker 54 (41 tests) =&gt; 0:00:20.609205
 - Worker 55 (42 tests) =&gt; 0:00:18.892195
 - Worker 56 (42 tests) =&gt; 0:00:20.667337
 - Worker 57 (27 tests) =&gt; 0:00:19.006330
 - Worker 58 (22 tests) =&gt; 0:00:09.106135
 - Worker 59 (65 tests) =&gt; 0:00:22.119665
 - Worker 60 (48 tests) =&gt; 0:00:18.819997
 - Worker 61 (20 tests) =&gt; 0:00:00.027211
 - Worker 62 (31 tests) =&gt; 0:00:31.880609
 - Worker 63 (9 tests) =&gt; 0:00:18.125635</pre>

python314Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/vmldkllxa9nywqbjfc0nh4a8bdxiwimw-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/vmldkllxa9nywqbjfc0nh4a8bdxiwimw-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/vmldkllxa9nywqbjfc0nh4a8bdxiwimw-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/bcbv1s0a5xf2r3kmi0dqqzam4hn0knsm-python3.13-silver-platter-0.8.4-dist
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
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/1i9l3y74cslhx1iawy0z6ihhdvqi5q05-python3.14-silver-platter-0.8.4-dist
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
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

Error logs: `aarch64-linux`

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/s81lcrdqrwmvnqdl8h7m711xafjdx17f-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/c61jhm1yfk5b6spbdivsnw9hsqx0nn70-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/c61jhm1yfk5b6spbdivsnw9hsqx0nn70-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/c61jhm1yfk5b6spbdivsnw9hsqx0nn70-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.silver-platter
<pre>checking for references to /build/ in /nix/store/va844zg0bhms9ggk16khrmf06010pwn2-python3.13-silver-platter-0.8.4...
patching script interpreter paths in /nix/store/va844zg0bhms9ggk16khrmf06010pwn2-python3.13-silver-platter-0.8.4
stripping (with command strip and flags -S -p) in /nix/store/va844zg0bhms9ggk16khrmf06010pwn2-python3.13-silver-platter-0.8.4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/dzsbbhjqzmw3b6cfxbqg52ml759k2g7q-python3.13-silver-platter-0.8.4-dist
checking for references to /build/ in /nix/store/dzsbbhjqzmw3b6cfxbqg52ml759k2g7q-python3.13-silver-platter-0.8.4-dist...
patching script interpreter paths in /nix/store/dzsbbhjqzmw3b6cfxbqg52ml759k2g7q-python3.13-silver-platter-0.8.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/m4m50yqpvv39z1yiaxx9w8g4lr8k50b5-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/m4m50yqpvv39z1yiaxx9w8g4lr8k50b5-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/m4m50yqpvv39z1yiaxx9w8g4lr8k50b5-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.silver-platter
<pre>checking for references to /build/ in /nix/store/js17px6mf64x8v4f6w9w8zkzf4wiwg6i-python3.14-silver-platter-0.8.4...
patching script interpreter paths in /nix/store/js17px6mf64x8v4f6w9w8zkzf4wiwg6i-python3.14-silver-platter-0.8.4
stripping (with command strip and flags -S -p) in /nix/store/js17px6mf64x8v4f6w9w8zkzf4wiwg6i-python3.14-silver-platter-0.8.4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/f1lkyk54ln0r06qqhz3qcn9dzz41r2cy-python3.14-silver-platter-0.8.4-dist
checking for references to /build/ in /nix/store/f1lkyk54ln0r06qqhz3qcn9dzz41r2cy-python3.14-silver-platter-0.8.4-dist...
patching script interpreter paths in /nix/store/f1lkyk54ln0r06qqhz3qcn9dzz41r2cy-python3.14-silver-platter-0.8.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---
WARNING: Some logs were not included in this report: there were too many.
