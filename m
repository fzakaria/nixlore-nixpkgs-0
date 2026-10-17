From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.15 -> 1.2.17
Date: Sat, 17 Oct 2026 18:36:44 +0000
Message-ID: <575344.c6238697642@nixpkgs.nixlore.dev>
In-Reply-To: <575344@nixpkgs.nixlore.dev>
References: <575344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575344#issuecomment-6238697642
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575344 --checkout commit`
Commit: `1f3f82d3ffa301d4822586b8c218f414067518f8`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 7 packages failed to build:

- devpi-client
- python313Packages.hg-git
- python314Packages.hg-git
- python313Packages.silver-platter
- python314Packages.silver-platter
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 242 packages built:

- ankiAddons.crowdanki
- bashate
- git-dumper
- breezy
- errbot
- calendar-cli
- gaphor
- errands
- haskellPackages.nvfetcher
- html5validator
- klaus (python314Packages.klaus)
- dvc
- jenkins-job-builder
- gtg
- dvc-with-remotes
- kolla
- flatpak-builder
- luarocks-packages-updater
- cabal2nix
- barbicanclient
- heatclient
- ironicclient
- manilaclient
- magnumclient
- glanceclient
- mistralclient
- inventree
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-attachments
- nix-prefetch-bzr
- nix-prefetch-scripts
- nvchecker
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-inventory
- nvfetcher
- netboxPlugins.netbox-bgp
- neutronclient
- pimsync
- openstackclient-full
- nix-update-source
- open-web-calendar
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- openstackclient
- python313Packages.aodhclient
- peering-manager
- python313Packages.buildstream-plugins-community
- padne
- python313Packages.cliff
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.dvc-studio-client
- python313Packages.comet-ml
- poetry
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.klaus
- poetryPlugins.poeblix
- python313Packages.gto
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-export
- python313Packages.nvchecker
- python313Packages.openstackdocstheme
- python313Packages.openstacksdk
- hydra
- python313Packages.os-client-config
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.osc-lib
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.kserve-storage
- python313Packages.oslo-db
- python313Packages.pygerber
- poetryPlugins.poetry-plugin-up
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- poetryPlugins.poetry-plugin-shell
- python313Packages.python-manilaclient
- python313Packages.python-magnumclient
- python313Packages.python-neutronclient
- python313Packages.python-mistralclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.caldav
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- prowler
- python313Packages.cometx
- python313Packages.swh-core
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-export
- python313Packages.swh-auth
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.tempest
- python313Packages.swh-scanner
- python314Packages.breezy
- python314Packages.buildstream-plugins-community
- python313Packages.swh-scheduler
- python314Packages.check-manifest
- python314Packages.cliff
- python313Packages.pyghmi
- python313Packages.python-novaclient
- python314Packages.debtcollector
- python314Packages.dulwich
- python313Packages.otcextensions
- python314Packages.comet-ml
- python314Packages.dvc-studio-client
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python313Packages.padne
- python314Packages.caldav
- python314Packages.aodhclient
- python314Packages.openstackdocstheme
- python314Packages.openstacksdk
- python314Packages.nvchecker
- python314Packages.osc-lib
- python314Packages.dvc
- python314Packages.osc-placement
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-concurrency
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.os-client-config
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.otcextensions
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.dvc-hdfs
- python314Packages.oslo-db
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.dvc-hdfs
- python314Packages.python-manilaclient
- python314Packages.padne
- python314Packages.pyghmi
- python314Packages.python-novaclient
- python314Packages.oslo-metrics
- python314Packages.python-octaviaclient
- python314Packages.python-swiftclient
- python314Packages.python-openstackclient
- python314Packages.kserve-storage
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.pygerber
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.python-barbicanclient
- python314Packages.python-watcherclient
- python314Packages.python-mistralclient
- python314Packages.python-troveclient
- python314Packages.swh-model
- python314Packages.python-magnumclient
- python314Packages.python-neutronclient
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.tempest
- python314Packages.swh-auth
- python314Packages.swh-web-client
- python314Packages.swh-scanner
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.swh-scheduler
- sigil
- vcs2l
- swiftclient
- watchgha
- xandikos
- zunclient
- watcherclient
- silver-platter
- python314Packages.cometx
- python314Packages.swh-export
- swh
- troveclient
- reno
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.kserve
- tests.home-assistant-components.caldav

---

Error logs: `x86_64-linux`

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/67xa5k5l3sqa4f66napryicg8vnryyki-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/67xa5k5l3sqa4f66napryicg8vnryyki-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/67xa5k5l3sqa4f66napryicg8vnryyki-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/9w777rmhdf7f149fy11kp66vgsv8ji8b-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/9w777rmhdf7f149fy11kp66vgsv8ji8b-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/9w777rmhdf7f149fy11kp66vgsv8ji8b-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/2hdijl7vr1x7m8zi57ll1lpzz7k070k4-python3.13-silver-platter-0.8.4-dist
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
<pre>patching script interpreter paths in /nix/store/vh5lb56l8zkpzhnkxqrkwyijrvvn6ag0-python3.14-silver-platter-0.8.4-dist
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

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmp4g9endkv...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 448 warnings in 202.76s (0:03:22) =</pre>
