From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dulwich: 1.2.17 -> 1.2.21
Date: Thu, 05 Nov 2026 21:43:45 +0000
Message-ID: <583779.c6670325782@nixpkgs.nixlore.dev>
In-Reply-To: <583779@nixpkgs.nixlore.dev>
References: <583779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583779#issuecomment-6670325782
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583779 --checkout commit`
Commit: `50f27d201904b1549e16bf91482e2241a223b251`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 11 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python313Packages.hg-git
- python313Packages.otcextensions
- python313Packages.silver-platter
- python313Packages.mmcv
- python314Packages.caldav
- python314Packages.hg-git
- python314Packages.otcextensions
- python314Packages.silver-platter
- python314Packages.mmcv

  ✅ 189 packages built:

- ankiAddons.crowdanki
- bashate
- breezy
- barbicanclient
- devpi-client
- git-dumper
- cabal2nix
- glanceclient
- heatclient
- html5validator
- ironicclient
- jenkins-job-builder
- klaus (python314Packages.klaus)
- kolla
- haskellPackages.nvfetcher
- dvc
- manilaclient
- luarocks-packages-updater
- dvc-with-remotes
- nix-prefetch-bzr
- magnumclient
- nix-update-source
- nvchecker
- nvfetcher
- openstackclient
- mistralclient
- pimsync
- nix-prefetch-scripts
- neutronclient
- openstackclient-full
- poetry
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-shell
- python313Packages.aodhclient
- poetryPlugins.poetry-plugin-migrate
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.cliff
- poetryPlugins.poeblix
- python313Packages.comet-ml
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.dvc
- python313Packages.dvc-studio-client
- python313Packages.dvc-hdfs
- python313Packages.gto
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.klaus
- python313Packages.kserve-storage
- python313Packages.cometx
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
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.pygerber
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
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.mmengine
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-export
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tempest
- python314Packages.aodhclient
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.cliff
- python314Packages.comet-ml
- python313Packages.swh-web-client
- python314Packages.debtcollector
- python314Packages.dulwich
- python314Packages.dvc
- python314Packages.cometx
- python314Packages.dvc-studio-client
- python314Packages.dvc-hdfs
- python314Packages.gto
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.kserve-storage
- python314Packages.dvclive
- python313Packages.swh-scanner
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
- python314Packages.pygerber
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.mmengine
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
- python314Packages.python-cinderclient
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.simplekv
- prowler
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.swh-scanner
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.tempest
- python314Packages.swh-export
- python314Packages.swh-web-client
- python314Packages.swh-scheduler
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

python313Packages.caldav
<pre>
/nix/store/jbw3k1c5fv6c0n5w9987xp8izg624krr-python3.13-niquests-3.21.2/lib/python3.13/site-packages/niquests/adapters.py:985: ConnectionError
=============================== warnings summary ===============================
tests/test_caldav_unit.py::TestTestKeyPrefix::test_deprecated_key_does_not_break_the_test_run
  /nix/var/nix/builds/nix-42810-1806746394/source/caldav/config.py:631: FutureWarning: The config key &#x27;testing_allowed&#x27; is deprecated, use &#x27;test_allowed&#x27; instead
    if get_test_setting(section_data, &quot;test_allowed&quot;):

tests/test_caldav_unit.py::TestTestKeyPrefix::test_deprecated_key_does_not_break_the_test_run
  /nix/var/nix/builds/nix-42810-1806746394/source/caldav/config.py:149: FutureWarning: The compatibility profile &#x27;zimbra&#x27; has been renamed to &#x27;zimbra_8_8&#x27; - the profile was measured against a Zimbra 8.8 docker image; use zimbra_10_1 for a current Zimbra.  Update your configuration.
    return _lookup_feature_profile(features)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_docs.py::DocTests::test_async_ref - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-48...
FAILED tests/test_docs.py::DocTests::test_async_tutorial - caldav.lib.error.DAVError: DAVError at &#x27;Failed to connect to CalDAV server ...
FAILED tests/test_docs.py::DocTests::test_tutorial - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;add_event&#x27;
FAILED tests/test_examples.py::TestExamples::test_get_events_example - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_examples.py::TestExamples::test_basic_usage_examples - RuntimeError: Xandikos failed to start after 60 seconds
ERROR tests/test_examples.py::TestExamples::test_basic_usage_examples - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-57...
= 4 failed, 1829 passed, 31 skipped, 1 xpassed, 2 warnings, 2 errors in 560.01s (0:09:20) =</pre>

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/igbn577l0ylqad4ks9asxlprkjavfvg0-python3-3.13.16/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/1f45zjhj99k28hd7q0wkmja15zr66pmk-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/1f45zjhj99k28hd7q0wkmja15zr66pmk-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/1f45zjhj99k28hd7q0wkmja15zr66pmk-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.otcextensions
<pre> - Failed: 36
Sum of execute time for each test: 62.4159 sec.

==============
Worker Balance
==============
 - Worker 0 (170 tests) =&gt; 0:00:05.251126
 - Worker 1 (170 tests) =&gt; 0:00:04.905388
 - Worker 2 (170 tests) =&gt; 0:00:04.237160
 - Worker 3 (170 tests) =&gt; 0:00:04.499516
 - Worker 4 (170 tests) =&gt; 0:00:05.226907
 - Worker 5 (170 tests) =&gt; 0:00:04.560582
 - Worker 6 (170 tests) =&gt; 0:00:03.535762
 - Worker 7 (170 tests) =&gt; 0:00:04.571084
 - Worker 8 (170 tests) =&gt; 0:00:04.245556
 - Worker 9 (170 tests) =&gt; 0:00:04.469947
 - Worker 10 (169 tests) =&gt; 0:00:04.783392
 - Worker 11 (169 tests) =&gt; 0:00:04.066661
 - Worker 12 (169 tests) =&gt; 0:00:04.530648
 - Worker 13 (169 tests) =&gt; 0:00:04.831069</pre>

python313Packages.silver-platter
<pre>stripping (with command strip and flags -S) in /nix/store/9i18pr4w3cj6dqvb2rd118fhjy14r2vi-python3.13-silver-platter-0.8.4/lib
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

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/26y7g3sw3x9l7b3s73iavdk2gax0jvqa-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/26y7g3sw3x9l7b3s73iavdk2gax0jvqa-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.caldav
<pre>ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_load_event - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_multi_get - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_sync - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_search_event - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_date_search_and_freebusy - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_cancel_single_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_alarm - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_todo_recurring_complete_safe - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_todo_datesearch - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_find_calendar_owner - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_issue_397 - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_change_attendee_status_with_email_given - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_edit_single_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_child_parent - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_offset_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_calendar_and_event_from_vobject - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_event_from_ical[Event] - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_task_list_and_todo - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_caldav.py::TestGetCalendarsConfig::test_multi_server_meta_section - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-17...
= 9 failed, 1799 passed, 32 skipped, 1 xpassed, 2 warnings, 26 errors in 245.02s (0:04:05) =</pre>

python314Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/qx43y591irhrwnrd792slq52k996r3ly-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/qx43y591irhrwnrd792slq52k996r3ly-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/qx43y591irhrwnrd792slq52k996r3ly-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.otcextensions
<pre> - Failed: 36
Sum of execute time for each test: 58.9751 sec.

==============
Worker Balance
==============
 - Worker 0 (170 tests) =&gt; 0:00:04.940354
 - Worker 1 (170 tests) =&gt; 0:00:04.609731
 - Worker 2 (170 tests) =&gt; 0:00:03.842151
 - Worker 3 (170 tests) =&gt; 0:00:04.142430
 - Worker 4 (170 tests) =&gt; 0:00:04.768438
 - Worker 5 (170 tests) =&gt; 0:00:04.274409
 - Worker 6 (170 tests) =&gt; 0:00:03.840480
 - Worker 7 (170 tests) =&gt; 0:00:04.243680
 - Worker 8 (170 tests) =&gt; 0:00:04.043009
 - Worker 9 (170 tests) =&gt; 0:00:04.200293
 - Worker 10 (169 tests) =&gt; 0:00:04.408204
 - Worker 11 (169 tests) =&gt; 0:00:03.968227
 - Worker 12 (169 tests) =&gt; 0:00:04.271880
 - Worker 13 (169 tests) =&gt; 0:00:04.408698</pre>

python314Packages.silver-platter
<pre>stripping (with command strip and flags -S) in /nix/store/mml7njnkhbcd2fhlj0xng3jvl1jrj1bd-python3.14-silver-platter-0.8.4/lib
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
  File &quot;/nix/store/7gq4ma2csggd856csjc06qz846zjvslf-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7gq4ma2csggd856csjc06qz846zjvslf-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
