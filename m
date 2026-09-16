From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.10 -> 1.2.15
Date: Wed, 16 Sep 2026 02:31:07 +0000
Message-ID: <563745.c5691133667@nixpkgs.nixlore.dev>
In-Reply-To: <563745@nixpkgs.nixlore.dev>
References: <563745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563745#issuecomment-5691133667
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563745 --checkout commit`
Commit: `2fcd3278d2be06204c881f1e9f7eb133d14a5de2`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 9 packages failed to build:

- devpi-client
- hydra
- pimsync
- python313Packages.hg-git
- python313Packages.check-manifest
- python314Packages.check-manifest
- python314Packages.hg-git
- python313Packages.silver-platter
- python314Packages.silver-platter

  ✅ 226 packages built:

- git-dumper
- bashate
- barbicanclient
- heatclient
- glanceclient
- errands
- html5validator
- ironicclient
- gaphor
- klaus (python314Packages.klaus)
- kolla
- jenkins-job-builder
- breezy
- magnumclient
- mistralclient
- manilaclient
- dvc-with-remotes
- dvc
- calendar-cli
- errbot
- gtg
- flatpak-builder
- luarocks-packages-updater
- cabal2nix
- haskellPackages.nvfetcher
- inventree
- netbox (netbox_4_6)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-plugin-prometheus-sd
- nix-prefetch-bzr
- nix-prefetch-scripts
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-routing
- nvchecker
- netboxPlugins.netbox-lifecycle
- neutronclient
- openstackclient-full
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-interface-synchronization
- padne
- openstackclient
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-secrets
- open-web-calendar
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-bgp
- poetryPlugins.poeblix
- poetry
- nvfetcher
- nix-update-source
- python313Packages.cliff
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-export
- python313Packages.debtcollector
- poetryPlugins.poetry-audit-plugin
- python313Packages.dulwich
- poetryPlugins.poetry-plugin-shell
- netboxPlugins.netbox-data-flows
- poetryPlugins.poetry-plugin-up
- python313Packages.comet-ml
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.klaus
- netboxPlugins.netbox-contract
- python313Packages.breezy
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
- peering-manager
- python313Packages.dvc-studio-client
- python313Packages.aodhclient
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
- python313Packages.pyghmi
- python313Packages.python-troveclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.dvc
- python313Packages.scmrepo
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.python-watcherclient
- python313Packages.gto
- python313Packages.swh-auth
- python313Packages.swh-model
- python313Packages.dvc-hdfs
- python313Packages.pygerber
- python313Packages.padne
- python313Packages.swh-objstorage
- python313Packages.swh-web-client
- python313Packages.tempest
- python313Packages.swh-core
- python313Packages.swh-scanner
- python314Packages.aodhclient
- python314Packages.breezy
- python314Packages.cliff
- python313Packages.cometx
- python314Packages.debtcollector
- python314Packages.dulwich
- python313Packages.swh-journal
- python313Packages.swh-export
- python314Packages.dvc-studio-client
- python313Packages.swh-storage
- python313Packages.dvclive
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- prowler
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
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.otcextensions
- python314Packages.oslo-metrics
- python314Packages.pygerber
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.dvclive
- python314Packages.python-heatclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.dvc-hdfs
- python314Packages.python-novaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.dvc
- python314Packages.python-watcherclient
- python314Packages.python-zunclient
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.python-ironicclient
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python313Packages.swh-scheduler
- python314Packages.python-octaviaclient
- python314Packages.python-zaqarclient
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.swh-auth
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.swh-scanner
- python314Packages.tempest
- python314Packages.swh-objstorage
- python314Packages.swh-core
- silver-platter
- swiftclient
- python313Packages.caldav
- vcs2l
- troveclient
- watchgha
- sigil
- xandikos
- python314Packages.swh-export
- zunclient
- watcherclient
- python314Packages.caldav
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.padne
- python314Packages.comet-ml
- reno
- python314Packages.mmengine
- python314Packages.cometx
- swh
- python314Packages.mmcv

---

Error logs: `x86_64-linux`

pimsync
<pre>     Running tests/test_unix_socket.rs (target/x86_64-unknown-linux-gnu/release/deps/test_unix_socket-7262d27d55564cfc)

running 1 test
test sync_vdir_to_xandikos_via_unix_socket ... FAILED

failures:

---- sync_vdir_to_xandikos_via_unix_socket stdout ----

thread &#x27;sync_vdir_to_xandikos_via_unix_socket&#x27; (2273) panicked at tests/test_unix_socket.rs:44:13:
xandikos did not create socket at /build/.tmpHklAua/xandikos.sock within 2s
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    sync_vdir_to_xandikos_via_unix_socket

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.14s

error: test failed, to rerun pass `--test test_unix_socket`</pre>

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

python313Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[71 chars]f54f3160&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[72 chars]54f3ca0&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[71 chars]f5400050&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[72 chars]5401220&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[71 chars]f5401400&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[71 chars]f5402030&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[71 chars]f54f3ed0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[69 chars]fff54f3340&gt;, &lt;setuptools.command.egg_info._N...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[72 chars]5403200&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[70 chars]ff5041a40&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[71 chars]f5494870&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[71 chars]f5403390&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[71 chars]f50414f0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[71 chars]f50c06e0&gt;, &lt;setuptools.command.egg_info._Nor...
========== 17 failed, 111 passed, 20 skipped, 1 deselected in 11.89s ===========</pre>

python314Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[70 chars]ff4e38f50&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[72 chars]4e4b660&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[71 chars]f4e3a300&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[71 chars]f4e3b480&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[71 chars]f4e3b930&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[70 chars]ff4e4bd90&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[71 chars]f4e42bc0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[70 chars]ff4e43390&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[71 chars]f4e40e60&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[71 chars]f4e41130&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[70 chars]ff4ead860&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[71 chars]f4eafa20&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[71 chars]f4eacb40&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[71 chars]f4ead270&gt;, &lt;setuptools.command.egg_info._Nor...
========== 17 failed, 111 passed, 20 skipped, 1 deselected in 23.41s ===========</pre>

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
<pre>patching script interpreter paths in /nix/store/czriln2mdmyrncdfp4a8s54zn454kclm-python3.13-silver-platter-0.8.4-dist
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
<pre>patching script interpreter paths in /nix/store/p63ws9riflxapsp6incyiw6b2k77hgr5-python3.14-silver-platter-0.8.4-dist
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
