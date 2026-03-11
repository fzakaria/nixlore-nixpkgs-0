From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dulwich: 1.0.0 -> 1.1.0
Date: Wed, 11 Mar 2026 18:51:59 +0000
Message-ID: <498973.c4041418839@nixpkgs.nixlore.dev>
In-Reply-To: <498973@nixpkgs.nixlore.dev>
References: <498973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498973#issuecomment-4041418839
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498973`
Commit: `764b2eb07d71a36029533815766a98138fcf471d`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 18 packages failed to build:

- calendar-cli
- calendar-cli.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.hg-git
- python314Packages.hg-git.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist

  :white_check_mark: 308 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- breezy (python313Packages.breezy)
- breezy.dist (python313Packages.breezy.dist)
- cabal2nix
- devpi-client
- devpi-client.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- git-dumper
- git-dumper.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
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
- netbox (netbox_4_4)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- openllm
- openllm.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- prowler
- prowler.dist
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
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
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
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.breezy
- python314Packages.breezy.dist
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
- python314Packages.dvc-studio-client
- python314Packages.dvc-studio-client.dist
- python314Packages.gto
- python314Packages.gto.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.klaus
- python314Packages.klaus.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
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
- python314Packages.tempest
- python314Packages.tempest.dist
- reno
- reno.dist
- sigil
- silver-platter
- vcstool
- vcstool.dist
- watchgha
- watchgha.dist
- xandikos
- xandikos.dist

---

Error logs: `aarch64-darwin`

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
removing build/bdist.macosx-14.0-arm64/wheel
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

python313Packages.hg-git
<pre>  File &quot;/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/600s8zkv4middzx06h155bsrfmx28wd2-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 160, in &lt;module&gt;
    from . import commands
  File &quot;/nix/store/600s8zkv4middzx06h155bsrfmx28wd2-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/commands.py&quot;, line 26, in &lt;module&gt;
    from . import verify
  File &quot;/nix/store/600s8zkv4middzx06h155bsrfmx28wd2-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/verify.py&quot;, line 16, in &lt;module&gt;
    from . import git2hg
  File &quot;/nix/store/600s8zkv4middzx06h155bsrfmx28wd2-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/git2hg.py&quot;, line 8, in &lt;module&gt;
    from dulwich.refs import (
    ...&lt;3 lines&gt;...
    )
ImportError: cannot import name &#x27;ANNOTATED_TAG_SUFFIX&#x27; from &#x27;dulwich.refs&#x27; (/nix/store/slccj8i4c1w8xmbjjjzdda922n89zg2n-python3.13-dulwich-1.1.0/lib/python3.13/site-packages/dulwich/refs.py)</pre>

python314Packages.hg-git
<pre>  File &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/ammm49g059rpzkl3rbsdgpk0w83aqvpq-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 160, in &lt;module&gt;
    from . import commands
  File &quot;/nix/store/ammm49g059rpzkl3rbsdgpk0w83aqvpq-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/commands.py&quot;, line 26, in &lt;module&gt;
    from . import verify
  File &quot;/nix/store/ammm49g059rpzkl3rbsdgpk0w83aqvpq-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/verify.py&quot;, line 16, in &lt;module&gt;
    from . import git2hg
  File &quot;/nix/store/ammm49g059rpzkl3rbsdgpk0w83aqvpq-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/git2hg.py&quot;, line 8, in &lt;module&gt;
    from dulwich.refs import (
    ...&lt;3 lines&gt;...
    )
ImportError: cannot import name &#x27;ANNOTATED_TAG_SUFFIX&#x27; from &#x27;dulwich.refs&#x27; (/nix/store/4p69aaylkl16cbk7h5fn8fxc2bviw8j8-python3.14-dulwich-1.1.0/lib/python3.14/site-packages/dulwich/refs.py)</pre>

python314Packages.python-troveclient
<pre> - Failed: 2
Sum of execute time for each test: 10.0738 sec.

==============
Worker Balance
==============
 - Worker 0 (29 tests) =&gt; 0:00:00.496144
 - Worker 1 (29 tests) =&gt; 0:00:00.806271
 - Worker 2 (29 tests) =&gt; 0:00:00.657305
 - Worker 3 (29 tests) =&gt; 0:00:00.980119
 - Worker 4 (29 tests) =&gt; 0:00:00.674878
 - Worker 5 (29 tests) =&gt; 0:00:00.460471
 - Worker 6 (28 tests) =&gt; 0:00:01.528269
 - Worker 7 (28 tests) =&gt; 0:00:00.841391
 - Worker 8 (28 tests) =&gt; 0:00:00.611018
 - Worker 9 (28 tests) =&gt; 0:00:00.419554
 - Worker 10 (28 tests) =&gt; 0:00:00.824439
 - Worker 11 (28 tests) =&gt; 0:00:00.617400
 - Worker 12 (28 tests) =&gt; 0:00:00.627008
 - Worker 13 (28 tests) =&gt; 0:00:00.645090</pre>
