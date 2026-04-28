From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.1.0 -> 1.2.0
Date: Tue, 28 Apr 2026 00:21:42 +0000
Message-ID: <514200.c4331425925@nixpkgs.nixlore.dev>
In-Reply-To: <514200@nixpkgs.nixlore.dev>
References: <514200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514200#issuecomment-4331425925
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514200`
Commit: `cbca27041eec11720ecb66a755060d0d55693734`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 4 packages failed to build:

- python313Packages.cometx
- python313Packages.cometx.dist
- python314Packages.cometx
- python314Packages.cometx.dist

  :white_check_mark: 407 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- breezy (python313Packages.breezy)
- breezy.dist (python313Packages.breezy.dist)
- cabal2nix
- calendar-cli
- calendar-cli.dist
- devpi-client
- devpi-client.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- errands
- errbot
- errbot.dist
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- gaphor
- gaphor.dist
- git-dumper
- git-dumper.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- gtg
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- hydra
- hydra.doc
- inventree
- inventree.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- klaus (python313Packages.klaus)
- klaus.dist (python313Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- netbox (netbox_4_5)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- open-web-calendar
- open-web-calendar.dist
- openllm
- openllm.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- peering-manager
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-migrate.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- prowler
- prowler.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.debtcollector
- python313Packages.debtcollector.dist
- python313Packages.dulwich
- python313Packages.dulwich.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.openstackdocstheme
- python313Packages.openstackdocstheme.dist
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
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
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
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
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
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.silver-platter
- python313Packages.silver-platter.dist
- python313Packages.simplekv
- python313Packages.simplekv.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stestrCheckHook
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.breezy
- python314Packages.breezy.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.check-manifest
- python314Packages.check-manifest.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.debtcollector
- python314Packages.debtcollector.dist
- python314Packages.dulwich
- python314Packages.dulwich.dist
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-hdfs.dist
- python314Packages.dvc-studio-client
- python314Packages.dvc-studio-client.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.gto
- python314Packages.gto.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.hg-git
- python314Packages.hg-git.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.klaus
- python314Packages.klaus.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.openstackdocstheme
- python314Packages.openstackdocstheme.dist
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
- python314Packages.oslo-config
- python314Packages.oslo-config.dist
- python314Packages.oslo-context
- python314Packages.oslo-context.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-i18n
- python314Packages.oslo-i18n.dist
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
- python314Packages.pygerber
- python314Packages.pygerber.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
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
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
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
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.scmrepo
- python314Packages.scmrepo.dist
- python314Packages.silver-platter
- python314Packages.silver-platter.dist
- python314Packages.simplekv
- python314Packages.simplekv.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stestrCheckHook
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- reno
- reno.dist
- sigil
- silver-platter
- swh
- tests.home-assistant-components.caldav
- vcs2l
- vcs2l.dist
- watchgha
- watchgha.dist
- xandikos
- xandikos.dist

---

Error logs: `x86_64-linux`

python313Packages.cometx
<pre>adding &#x27;cometx/tools/__init__.py&#x27;
adding &#x27;cometx/tools/dataset.py&#x27;
adding &#x27;cometx/tools/pointcloud.py&#x27;
adding &#x27;cometx-3.4.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;cometx-3.4.3.dist-info/METADATA&#x27;
adding &#x27;cometx-3.4.3.dist-info/WHEEL&#x27;
adding &#x27;cometx-3.4.3.dist-info/entry_points.txt&#x27;
adding &#x27;cometx-3.4.3.dist-info/top_level.txt&#x27;
adding &#x27;cometx-3.4.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cometx-3.4.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cometx-3.4.3-py3-none-any.whl
  - reportlab not installed
  - streamlit not installed
  - boto3 not installed</pre>
