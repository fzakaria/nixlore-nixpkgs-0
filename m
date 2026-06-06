From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Sat, 06 Jun 2026 19:05:52 +0000
Message-ID: <528874.c4640056776@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4640056776
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528874`
Commit: `0031bcfa22b0d3013a2ef33a1d608a576cfa95e0`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 6 packages failed to build:

- python313Packages.executorch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.swh-export

  :white_check_mark: 214 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- bashate
- breezy (python313Packages.breezy)
- cabal2nix
- calendar-cli
- devpi-client
- dvc (python313Packages.dvc)
- dvc-with-remotes
- errands
- errbot
- flatpak-builder
- gaphor
- git-dumper
- glanceclient (python313Packages.python-glanceclient)
- gtg
- heatclient (python313Packages.python-heatclient)
- html5validator
- hydra
- inventree
- ironicclient (python313Packages.python-ironicclient)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- klaus (python313Packages.klaus)
- kolla
- luarocks-packages-updater
- magnumclient (python313Packages.python-magnumclient)
- manilaclient (python313Packages.python-manilaclient)
- mistralclient (python313Packages.python-mistralclient)
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- neutronclient (python313Packages.python-neutronclient)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- open-web-calendar
- openllm
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- peering-manager
- pimsync
- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- prowler
- python313Packages.caldav
- python313Packages.check-manifest
- python313Packages.cliff
- python313Packages.comet-ml
- python313Packages.cometx
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.dvc-hdfs
- python313Packages.dvc-studio-client
- python313Packages.dvclive
- python313Packages.gto
- python313Packages.hacking
- python313Packages.hg-git
- python313Packages.keystoneauth1
- python313Packages.openstackdocstheme
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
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
- python313Packages.pygerber
- python313Packages.pyghmi
- python313Packages.python-aodhclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-otcextensions
- swiftclient (python313Packages.python-swiftclient)
- troveclient (python313Packages.python-troveclient)
- watcherclient (python313Packages.python-watcherclient)
- python313Packages.python-zaqarclient
- zunclient (python313Packages.python-zunclient)
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.silver-platter
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.tempest
- python313Packages.torchtune
- python314Packages.breezy
- python314Packages.caldav
- python314Packages.check-manifest
- python314Packages.cliff
- python314Packages.comet-ml
- python314Packages.cometx
- python314Packages.debtcollector
- python314Packages.dulwich
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-studio-client
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.hacking
- python314Packages.hg-git
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.klaus
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.openstackdocstheme
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.pygerber
- python314Packages.pyghmi
- python314Packages.python-aodhclient
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-otcextensions
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.silver-platter
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.tempest
- reno
- sigil
- silver-platter
- swh
- vcs2l
- watchgha
- xandikos

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>  File &quot;/build/executorch/extension/llm/tokenizers/test/test_python_bindings.py&quot;, line 94, in test_version
    self.assertEqual(pytorch_tokenizers.__version__, &quot;0.1.0&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 907, in assertEqual
    assertion_func(first, second, msg=msg)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1273, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0

=========================== short test summary info ============================
FAILED extension/llm/tokenizers/test/test_python_bindings.py::TestPythonBindings::test_version - AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0
==== 1 failed, 1341 passed, 12 skipped, 29 deselected in 1096.11s (0:18:16) ====</pre>

python313Packages.mmengine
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
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 450 warnings in 259.73s (0:04:19) =</pre>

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
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 516 warnings in 277.88s (0:04:37) =</pre>

python314Packages.swh-export
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.11.7
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>
