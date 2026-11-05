From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dulwich: 1.2.17 -> 1.2.21
Date: Thu, 05 Nov 2026 21:51:08 +0000
Message-ID: <583779.c6670482965@nixpkgs.nixlore.dev>
In-Reply-To: <583779@nixpkgs.nixlore.dev>
References: <583779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583779#issuecomment-6670482965
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583779`
Commit: `50f27d201904b1549e16bf91482e2241a223b251`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 9 packages failed to build:

- inventree
- python313Packages.hg-git
- python313Packages.otcextensions
- python313Packages.mmcv
- python313Packages.silver-platter
- python314Packages.hg-git
- python314Packages.otcextensions
- python314Packages.silver-platter
- python314Packages.mmcv

  ✅ 248 packages built:

- ankiAddons.crowdanki
- git-dumper
- bashate
- glanceclient
- barbicanclient
- heatclient
- gaphor
- html5validator
- breezy
- gtg
- calendar-cli
- errands
- klaus (python314Packages.klaus)
- flatpak-builder
- ironicclient
- manilaclient
- jenkins-job-builder
- dvc
- devpi-client
- magnumclient
- dvc-with-remotes
- mistralclient
- kolla
- haskellPackages.nvfetcher
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-bgp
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
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-napalm-plugin
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nvchecker
- netboxPlugins.netbox-config-backup
- luarocks-packages-updater
- open-web-calendar
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-documents
- neutronclient
- nvfetcher
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-data-flows
- openstackclient
- openstackclient-full
- cabal2nix
- pimsync
- errbot
- python313Packages.aodhclient
- peering-manager
- padne
- python313Packages.cliff
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.comet-ml
- prowler
- python313Packages.dvc-studio-client
- python313Packages.buildstream-plugins-community
- python313Packages.cometx
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.klaus
- python313Packages.gto
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.nvchecker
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
- python313Packages.kserve-storage
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.oslo-metrics
- python313Packages.kserve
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
- python313Packages.mmengine
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.python-watcherclient
- python313Packages.padne
- python313Packages.caldav
- python313Packages.python-troveclient
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.pygerber
- python313Packages.swh-core
- python313Packages.swh-auth
- python313Packages.qiskit-aer
- python313Packages.swh-model
- python313Packages.qiskit-optimization
- python313Packages.swh-objstorage
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-export
- python313Packages.tempest
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python314Packages.aodhclient
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.cliff
- python314Packages.comet-ml
- python313Packages.qiskit-nature
- python314Packages.debtcollector
- python314Packages.dulwich
- python314Packages.caldav
- python313Packages.swh-scanner
- python314Packages.dvc-studio-client
- python314Packages.buildstream-plugins-community
- python314Packages.dvc
- python314Packages.hacking
- python314Packages.gto
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.kserve-storage
- python313Packages.qiskit-finance
- python314Packages.nvchecker
- python314Packages.openstackdocstheme
- python314Packages.openstacksdk
- python314Packages.cometx
- python314Packages.osc-lib
- python314Packages.dvc-hdfs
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
- python314Packages.os-client-config
- python314Packages.osc-placement
- python314Packages.pyghmi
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
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.qiskit-aer
- python314Packages.qiskit-finance
- python314Packages.qiskit-nature
- python314Packages.qiskit-optimization
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.pygerber
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-export
- python314Packages.swh-scanner
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.tempest
- python314Packages.swh-scheduler
- python314Packages.dvclive
- silver-platter
- sigil
- swiftclient
- python314Packages.padne
- troveclient
- vcs2l
- watcherclient
- watchgha
- xandikos
- zunclient
- python314Packages.mmengine
- swh
- tests.home-assistant-components.caldav
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- hydra
- reno

---

Error logs: `x86_64-linux`

inventree
<pre>    raise exc_value
  File &quot;/nix/store/0n5wm13186w0iynsw154k0gv942ynfr4-python3.14-django-5.2.18/lib/python3.14/site-packages/django/core/handlers/exception.py&quot;, line 55, in inner
    response = get_response(request)
  File &quot;/nix/store/0n5wm13186w0iynsw154k0gv942ynfr4-python3.14-django-5.2.18/lib/python3.14/site-packages/django/core/handlers/base.py&quot;, line 185, in _get_response
    response = middleware_method(
        request, callback, callback_args, callback_kwargs
    )
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 267, in process_view
    if self.is_multifactor_logged_in(request):
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 249, in is_multifactor_logged_in
    did_use_passwordless_login(request)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
TypeError: did_use_passwordless_login() missing 1 required positional argument: &#x27;user&#x27;

----------------------------------------------------------------------
Ran 44 tests in 8.876s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/87y52m98r8xfi7k8fs7ap867x4bdbkqx-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/87y52m98r8xfi7k8fs7ap867x4bdbkqx-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/87y52m98r8xfi7k8fs7ap867x4bdbkqx-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.otcextensions
<pre> - Worker 12 (74 tests) =&gt; 0:00:00.366175
 - Worker 13 (74 tests) =&gt; 0:00:00.291006
 - Worker 14 (74 tests) =&gt; 0:00:00.518141
 - Worker 15 (74 tests) =&gt; 0:00:00.268984
 - Worker 16 (74 tests) =&gt; 0:00:00.379616
 - Worker 17 (74 tests) =&gt; 0:00:00.619500
 - Worker 18 (74 tests) =&gt; 0:00:00.341230
 - Worker 19 (74 tests) =&gt; 0:00:01.200552
 - Worker 20 (74 tests) =&gt; 0:00:01.046141
 - Worker 21 (74 tests) =&gt; 0:00:00.427090
 - Worker 22 (74 tests) =&gt; 0:00:01.071755
 - Worker 23 (74 tests) =&gt; 0:00:00.983967
 - Worker 24 (74 tests) =&gt; 0:00:00.728222
 - Worker 25 (74 tests) =&gt; 0:00:01.343061
 - Worker 26 (74 tests) =&gt; 0:00:00.785474
 - Worker 27 (74 tests) =&gt; 0:00:00.431153
 - Worker 28 (74 tests) =&gt; 0:00:00.909280
 - Worker 29 (74 tests) =&gt; 0:00:00.317247
 - Worker 30 (74 tests) =&gt; 0:00:00.382984
 - Worker 31 (74 tests) =&gt; 0:00:00.613899</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.silver-platter
<pre>stripping (with command strip and flags -S -p) in /nix/store/c03bb4fzfxfjqblw6s929hv08ax9d42a-python3.13-silver-platter-0.8.4/lib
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
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/mrmy42qdp4z7c2w5z4y2cffg26rc7ma0-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/mrmy42qdp4z7c2w5z4y2cffg26rc7ma0-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/mrmy42qdp4z7c2w5z4y2cffg26rc7ma0-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.otcextensions
<pre> - Worker 12 (74 tests) =&gt; 0:00:00.528142
 - Worker 13 (74 tests) =&gt; 0:00:00.188276
 - Worker 14 (74 tests) =&gt; 0:00:00.474296
 - Worker 15 (74 tests) =&gt; 0:00:00.382939
 - Worker 16 (74 tests) =&gt; 0:00:00.827007
 - Worker 17 (74 tests) =&gt; 0:00:00.533023
 - Worker 18 (74 tests) =&gt; 0:00:00.493882
 - Worker 19 (74 tests) =&gt; 0:00:00.278554
 - Worker 20 (74 tests) =&gt; 0:00:01.008461
 - Worker 21 (74 tests) =&gt; 0:00:00.453751
 - Worker 22 (74 tests) =&gt; 0:00:00.956285
 - Worker 23 (74 tests) =&gt; 0:00:00.839278
 - Worker 24 (74 tests) =&gt; 0:00:00.545392
 - Worker 25 (74 tests) =&gt; 0:00:00.421293
 - Worker 26 (74 tests) =&gt; 0:00:00.599516
 - Worker 27 (74 tests) =&gt; 0:00:00.455237
 - Worker 28 (74 tests) =&gt; 0:00:01.268084
 - Worker 29 (74 tests) =&gt; 0:00:00.655873
 - Worker 30 (74 tests) =&gt; 0:00:00.344444
 - Worker 31 (74 tests) =&gt; 0:00:00.576241</pre>

python314Packages.silver-platter
<pre>stripping (with command strip and flags -S -p) in /nix/store/mcz3bh4mlv382dynn1q6ifg3sahwry23-python3.14-silver-platter-0.8.4/lib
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

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
