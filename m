From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dulwich: 1.0.0 -> 1.1.0
Date: Wed, 11 Mar 2026 18:59:55 +0000
Message-ID: <498973.c4041463516@nixpkgs.nixlore.dev>
In-Reply-To: <498973@nixpkgs.nixlore.dev>
References: <498973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498973#issuecomment-4041463516
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498973`
Commit: `764b2eb07d71a36029533815766a98138fcf471d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 27 packages failed to build:

- gaphor
- gaphor.dist
- inventree
- inventree.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.hg-git
- python314Packages.hg-git.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist
- swh

  :white_check_mark: 354 packages built:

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
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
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
- tests.home-assistant-component-tests.caldav
- vcstool
- vcstool.dist
- watchgha
- watchgha.dist
- xandikos
- xandikos.dist

---

Error logs: `x86_64-linux`

gaphor
<pre>gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
  /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:377: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    default_stmt.setParseAction(push_default_stmt)

gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
  /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:379: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    subgraph.setParseAction(push_subgraph_stmt)

gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
  /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:380: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    graph_stmt.setParseAction(push_graph_stmt)

gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
  /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:381: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    parser.setParseAction(push_top_graph_stmt)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED gaphor/storage/tests/test_mergeconflict.py::test_split_git_repo - AttributeError: module &#x27;dulwich.porcelain&#x27; has no attribute &#x27;checkout_branch&#x27;
=== 1 failed, 1716 passed, 148 deselected, 1 xfailed, 12 warnings in 26.96s ====</pre>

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

python313Packages.executorch
<pre>[ 96%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-fill/xx-fill-sse2-u64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p16-sse2-u16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 97%] Linking C static library libxnnpack-microkernels-prod.a
[ 97%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.hg-git
<pre>  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/a37523hb632wqdgvr2g2mc8h34280417-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 160, in &lt;module&gt;
    from . import commands
  File &quot;/nix/store/a37523hb632wqdgvr2g2mc8h34280417-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/commands.py&quot;, line 26, in &lt;module&gt;
    from . import verify
  File &quot;/nix/store/a37523hb632wqdgvr2g2mc8h34280417-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/verify.py&quot;, line 16, in &lt;module&gt;
    from . import git2hg
  File &quot;/nix/store/a37523hb632wqdgvr2g2mc8h34280417-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/git2hg.py&quot;, line 8, in &lt;module&gt;
    from dulwich.refs import (
    ...&lt;3 lines&gt;...
    )
ImportError: cannot import name &#x27;ANNOTATED_TAG_SUFFIX&#x27; from &#x27;dulwich.refs&#x27; (/nix/store/ywq9x2p66pxbrdnccma9rwwawms4aznm-python3.13-dulwich-1.1.0/lib/python3.13/site-packages/dulwich/refs.py)</pre>

python313Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages[&quot;release&quot;])
&gt;       assert releases[removed_release_key] is None
E       AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1773253852.930|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:36025
=============================== warnings summary ===============================
../../nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None
============= 1 failed, 60 passed, 1 warning in 227.04s (0:03:47) ==============</pre>

python314Packages.hg-git
<pre>  File &quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/1p0q5mc1wm42pn7k3xdahyykndcf5al3-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 160, in &lt;module&gt;
    from . import commands
  File &quot;/nix/store/1p0q5mc1wm42pn7k3xdahyykndcf5al3-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/commands.py&quot;, line 26, in &lt;module&gt;
    from . import verify
  File &quot;/nix/store/1p0q5mc1wm42pn7k3xdahyykndcf5al3-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/verify.py&quot;, line 16, in &lt;module&gt;
    from . import git2hg
  File &quot;/nix/store/1p0q5mc1wm42pn7k3xdahyykndcf5al3-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/git2hg.py&quot;, line 8, in &lt;module&gt;
    from dulwich.refs import (
    ...&lt;3 lines&gt;...
    )
ImportError: cannot import name &#x27;ANNOTATED_TAG_SUFFIX&#x27; from &#x27;dulwich.refs&#x27; (/nix/store/6wxpf0mhm8j77pgp6vwl7clgbhqdcc6h-python3.14-dulwich-1.1.0/lib/python3.14/site-packages/dulwich/refs.py)</pre>

python314Packages.python-troveclient
<pre> - Worker 4 (17 tests) =&gt; 0:00:00.605606
 - Worker 5 (17 tests) =&gt; 0:00:00.784092
 - Worker 6 (17 tests) =&gt; 0:00:00.617796
 - Worker 7 (17 tests) =&gt; 0:00:00.649431
 - Worker 8 (17 tests) =&gt; 0:00:00.581113
 - Worker 9 (17 tests) =&gt; 0:00:00.535394
 - Worker 10 (17 tests) =&gt; 0:00:00.610114
 - Worker 11 (17 tests) =&gt; 0:00:00.663590
 - Worker 12 (17 tests) =&gt; 0:00:00.295570
 - Worker 13 (17 tests) =&gt; 0:00:00.341023
 - Worker 14 (16 tests) =&gt; 0:00:00.364331
 - Worker 15 (16 tests) =&gt; 0:00:00.499918
 - Worker 16 (16 tests) =&gt; 0:00:00.551804
 - Worker 17 (16 tests) =&gt; 0:00:00.548418
 - Worker 18 (16 tests) =&gt; 0:00:00.412163
 - Worker 19 (16 tests) =&gt; 0:00:00.518256
 - Worker 20 (16 tests) =&gt; 0:00:00.334778
 - Worker 21 (16 tests) =&gt; 0:00:00.530202
 - Worker 22 (16 tests) =&gt; 0:00:00.328630
 - Worker 23 (16 tests) =&gt; 0:00:00.782565</pre>
