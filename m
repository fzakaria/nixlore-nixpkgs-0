From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.10 -> 1.2.15
Date: Wed, 16 Sep 2026 02:52:58 +0000
Message-ID: <563745.c5691331829@nixpkgs.nixlore.dev>
In-Reply-To: <563745@nixpkgs.nixlore.dev>
References: <563745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563745#issuecomment-5691331829
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563745 --checkout commit`
Commit: `2fcd3278d2be06204c881f1e9f7eb133d14a5de2`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 7 packages failed to build:

- devpi-client
- python313Packages.check-manifest
- python313Packages.hg-git
- python313Packages.silver-platter
- python314Packages.hg-git
- python314Packages.check-manifest
- python314Packages.silver-platter

  ✅ 205 packages built:

- bashate
- breezy
- calendar-cli
- cabal2nix
- git-dumper
- barbicanclient
- glanceclient
- heatclient
- html5validator
- ironicclient
- jenkins-job-builder
- klaus (python314Packages.klaus)
- kolla
- luarocks-packages-updater
- haskellPackages.nvfetcher
- manilaclient
- dvc
- dvc-with-remotes
- magnumclient
- mistralclient
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-routing
- nix-prefetch-bzr
- nix-prefetch-scripts
- neutronclient
- nvchecker
- nix-update-source
- nvfetcher
- openstackclient
- netboxPlugins.netbox-floorplan-plugin
- pimsync
- openstackclient-full
- netboxPlugins.netbox-documents
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-export
- python313Packages.aodhclient
- poetryPlugins.poetry-audit-plugin
- python313Packages.breezy
- python313Packages.cliff
- python313Packages.comet-ml
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.caldav
- python313Packages.dvc
- python313Packages.dvc-studio-client
- python313Packages.dvclive
- python313Packages.gto
- python313Packages.hacking
- python313Packages.dvc-hdfs
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.klaus
- python313Packages.cometx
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
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.otcextensions
- prowler
- python313Packages.pyghmi
- python313Packages.python-barbicanclient
- python313Packages.pygerber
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
- python313Packages.python-cinderclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.python-troveclient
- python313Packages.scmrepo
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.simplekv
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-export
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.tempest
- python313Packages.swh-scanner
- python314Packages.breezy
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.cliff
- python314Packages.comet-ml
- python314Packages.aodhclient
- python314Packages.debtcollector
- python314Packages.dulwich
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-studio-client
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.cometx
- python314Packages.nvchecker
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
- python314Packages.otcextensions
- python314Packages.caldav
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
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.pygerber
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-export
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.tempest
- python314Packages.swh-scanner
- python314Packages.mmengine
- python314Packages.mmcv
- silver-platter
- swiftclient
- troveclient
- vcs2l
- watcherclient
- watchgha
- xandikos
- zunclient
- sigil
- swh
- reno

---

Error logs: `aarch64-darwin`

python313Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[69 chars]9aecff0&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[69 chars]9b08140&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[68 chars]09aed8b0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[69 chars]9aeea30&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[67 chars]109aeebc0&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[68 chars]09aef890&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[68 chars]09a837a0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[65 chars]0x109a83a70&gt;, &lt;setuptools.command.egg_info._...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[68 chars]09fed6d0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[65 chars]0x109aefe80&gt;, &lt;setuptools.command.egg_info._...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[65 chars]0x109a83750&gt;, &lt;setuptools.command.egg_info._...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[67 chars]109fa7d90&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[68 chars]09b0b250&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[68 chars]09fa7660&gt;, &lt;setuptools.command.egg_info._Nor...
=========== 17 failed, 111 passed, 20 skipped, 1 deselected in 8.56s ===========</pre>

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/y5cgjdmf3mw3xdh6hamdgx0v8q0aiffs-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4mhq116cg46albad7ca80agyvj3vc9jb-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/4mhq116cg46albad7ca80agyvj3vc9jb-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/4mhq116cg46albad7ca80agyvj3vc9jb-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/qnd8dm6yx3y7y3y513yc7djl4ydbg0v3-python3.13-silver-platter-0.8.4-dist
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
  File &quot;/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/a65irgif7nmvkvlr2y8gjhpkf2wg1f10-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/a65irgif7nmvkvlr2y8gjhpkf2wg1f10-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/a65irgif7nmvkvlr2y8gjhpkf2wg1f10-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[16 chars]ls.command.egg_info._NormalizedMatcher objec...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[67 chars]10bf50d70&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[68 chars]0bf2d1d0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[65 chars]0x10bc7e2b0&gt;, &lt;setuptools.command.egg_info._...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[68 chars]0bf531b0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[68 chars]0bf53660&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[68 chars]0bf2d6d0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[68 chars]0bf2e260&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[68 chars]0bf2e620&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[68 chars]0bf2f8e0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[66 chars]x10bf2fbb0&gt;, &lt;setuptools.command.egg_info._N...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[68 chars]0bf9c0f0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[68 chars]0bf9cb90&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[68 chars]0bf9d950&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[68 chars]0bf9e0d0&gt;, &lt;setuptools.command.egg_info._Nor...
=========== 17 failed, 111 passed, 20 skipped, 1 deselected in 9.91s ===========</pre>

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/fmqrwp4p22cqwcx7spqd7g667ak5c18h-python3.14-silver-platter-0.8.4-dist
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
