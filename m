From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.10 -> 1.2.15
Date: Wed, 16 Sep 2026 19:27:32 +0000
Message-ID: <563745.c5703296729@nixpkgs.nixlore.dev>
In-Reply-To: <563745@nixpkgs.nixlore.dev>
References: <563745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563745#issuecomment-5703296729
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563745`
Commit: `adca85f72396b0ac3a01d2ec881ff5738147dcc4`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 4 packages failed to build:

- python313Packages.hg-git
- python313Packages.silver-platter
- python314Packages.hg-git
- python314Packages.silver-platter

  ✅ 231 packages built:

- kolla
- git-dumper
- klaus (python314Packages.klaus)
- bashate
- mistralclient
- haskellPackages.nvfetcher
- html5validator
- glanceclient
- errbot
- manilaclient
- jenkins-job-builder
- ironicclient
- heatclient
- gaphor
- barbicanclient
- breezy
- devpi-client
- cabal2nix
- flatpak-builder
- magnumclient
- luarocks-packages-updater
- dvc-with-remotes
- dvc
- hydra
- calendar-cli
- gtg
- nix-prefetch-bzr
- nix-update-source
- nvchecker
- nix-prefetch-scripts
- errands
- inventree
- open-web-calendar
- nvfetcher
- netboxPlugins.netbox-bgp
- netbox (netbox_4_6)
- neutronclient
- netboxPlugins.netbox-attachments
- padne
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-custom-objects
- pimsync
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- openstackclient
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-qrcode
- openstackclient-full
- python313Packages.debtcollector
- python313Packages.dulwich
- netboxPlugins.netbox-data-flows
- python313Packages.breezy
- netboxPlugins.netbox-floorplan-plugin
- python313Packages.dvc-studio-client
- python313Packages.gto
- python313Packages.hacking
- netboxPlugins.netbox-reorder-rack
- python313Packages.jenkins-job-builder
- python313Packages.klaus
- poetry
- netboxPlugins.netbox-lifecycle
- poetryPlugins.poeblix
- python313Packages.openstackdocstheme
- netboxPlugins.netbox-inventory
- python313Packages.openstacksdk
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.os-client-config
- python313Packages.nvchecker
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.oslo-db
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- python313Packages.otcextensions
- netboxPlugins.netbox-secrets
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-jenkins
- poetryPlugins.poetry-plugin-up
- python313Packages.python-designateclient
- python313Packages.python-neutronclient
- python313Packages.python-swiftclient
- python313Packages.python-novaclient
- python313Packages.python-openstackclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.reno
- python313Packages.python-zunclient
- poetryPlugins.poetry-plugin-shell
- python313Packages.python-troveclient
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.osprofiler
- poetryPlugins.poetry-audit-plugin
- python313Packages.oslo-metrics
- python313Packages.dvc
- python313Packages.swh-model
- python313Packages.scmrepo
- python313Packages.cliff
- python313Packages.swh-core
- python313Packages.swh-scanner
- python313Packages.tempest
- python313Packages.swh-web-client
- python313Packages.swh-auth
- python313Packages.comet-ml
- python314Packages.aodhclient
- python314Packages.cliff
- python314Packages.comet-ml
- python314Packages.check-manifest
- python314Packages.debtcollector
- python314Packages.dulwich
- python313Packages.dvclive
- python313Packages.aodhclient
- python313Packages.swh-journal
- python314Packages.dvc-studio-client
- python313Packages.swh-objstorage
- python313Packages.check-manifest
- python314Packages.hacking
- python313Packages.keystoneauth1
- python314Packages.jenkins-job-builder
- python313Packages.pyghmi
- python314Packages.gto
- python314Packages.openstackdocstheme
- python313Packages.pygerber
- python314Packages.nvchecker
- python314Packages.keystoneauth1
- python313Packages.simplekv
- python314Packages.breezy
- python313Packages.dvc-hdfs
- python314Packages.osc-placement
- python314Packages.openstacksdk
- python314Packages.oslo-i18n
- python313Packages.python-barbicanclient
- python314Packages.oslo-log
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.oslo-config
- python314Packages.osc-lib
- python314Packages.oslo-metrics
- python313Packages.swh-scheduler
- python314Packages.pygerber
- python314Packages.oslo-context
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python313Packages.python-cinderclient
- python314Packages.python-glanceclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- prowler
- python314Packages.python-cinderclient
- python314Packages.python-manilaclient
- python314Packages.os-client-config
- python314Packages.oslo-db
- python314Packages.osprofiler
- python314Packages.python-octaviaclient
- python314Packages.python-magnumclient
- python314Packages.python-swiftclient
- python314Packages.python-watcherclient
- python314Packages.python-openstackclient
- python314Packages.python-zaqarclient
- python314Packages.reno
- python314Packages.python-zunclient
- python314Packages.python-neutronclient
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.cometx
- python313Packages.python-octaviaclient
- python314Packages.python-heatclient
- python314Packages.dvc
- python314Packages.python-troveclient
- python314Packages.swh-core
- python314Packages.scmrepo
- python314Packages.swh-model
- python314Packages.pyghmi
- python314Packages.swh-scanner
- python314Packages.tempest
- python314Packages.swh-auth
- peering-manager
- python314Packages.otcextensions
- python314Packages.oslo-concurrency
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- silver-platter
- watchgha
- xandikos
- python313Packages.swh-storage
- vcs2l
- watcherclient
- python314Packages.swh-storage
- sigil
- python314Packages.python-mistralclient
- python314Packages.python-novaclient
- swiftclient
- python313Packages.caldav
- python313Packages.padne
- troveclient
- python314Packages.caldav
- python314Packages.swh-export
- python314Packages.dvc-hdfs
- python314Packages.swh-web-client
- python314Packages.dvclive
- python313Packages.mmcv
- python314Packages.swh-scheduler
- python313Packages.cometx
- python313Packages.swh-export
- reno
- python314Packages.padne
- zunclient
- python314Packages.mmengine
- swh
- python313Packages.mmengine
- python314Packages.mmcv

---

Error logs: `x86_64-linux`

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
  File &quot;/nix/store/8pwr328wikhdym459p5r1bwlgp421vk9-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/8pwr328wikhdym459p5r1bwlgp421vk9-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/8pwr328wikhdym459p5r1bwlgp421vk9-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/b70iyj7ixw2rsyypnfkj45v25ib70nmb-python3.13-silver-platter-0.8.4-dist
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
  File &quot;/nix/store/5jssxq9vjkfv3n1hafbjiv719x1rdlbk-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/5jssxq9vjkfv3n1hafbjiv719x1rdlbk-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/5jssxq9vjkfv3n1hafbjiv719x1rdlbk-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/yz34qra49ai3qj3r9mkgp3qzcvmp970d-python3.14-silver-platter-0.8.4-dist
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
