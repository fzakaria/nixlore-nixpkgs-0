From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Fri, 12 Jun 2026 19:12:30 +0000
Message-ID: <528874.c4694454576@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4694454576
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528874 --checkout commit`
Commit: `01969555eec8b8732979a675ab5ed153dc42d635`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 26 packages failed to build:

- calendar-cli
- errands
- gtg
- open-web-calendar
- openllm
- python313Packages.caldav
- python313Packages.executorch
- python314Packages.caldav
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.python-aodhclient
- python314Packages.python-designateclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-otcextensions
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.swh-export

  :white_check_mark: 194 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- bashate
- breezy (python313Packages.breezy)
- cabal2nix
- devpi-client
- dvc (python313Packages.dvc)
- dvc-with-remotes
- errbot
- flatpak-builder
- gaphor
- git-dumper
- glanceclient (python313Packages.python-glanceclient)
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
- python313Packages.mmcv
- python313Packages.mmengine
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
- python314Packages.mmcv
- python314Packages.mmengine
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
- python314Packages.python-cinderclient
- python314Packages.python-glanceclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-novaclient
- python314Packages.python-swiftclient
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

openllm
<pre>
During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.openllm-wrapped&quot;, line 6, in &lt;module&gt;
    from openllm.__main__ import app
  File &quot;{{storeDir}}/lib/python3.13/site-packages/openllm/__main__.py&quot;, line 7, in &lt;module&gt;
    from openllm.accelerator_spec import can_run, get_local_machine_spec
  File &quot;{{storeDir}}/lib/python3.13/site-packages/openllm/accelerator_spec.py&quot;, line 8, in &lt;module&gt;
    from openllm.common import BentoInfo, DeploymentTarget, output, Accelerator
  File &quot;{{storeDir}}/lib/python3.13/site-packages/openllm/common.py&quot;, line 22, in &lt;module&gt;
    REPO_DIR.mkdir(exist_ok=True, parents=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted: &#x27;/var/empty/.openllm&#x27;</pre>

python313Packages.caldav
<pre>FAILED tests/test_caldav.py::TestForServerXandikos::testSearchWithoutCompType - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerXandikos::testTodoRecurringCompleteSafe - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerXandikos::testUtf8Event - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerXandikos::testCreateOverwriteDeleteEvent - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerXandikos::testDateSearchAndFreeBusy - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerXandikos::testEditSingleRecurrence - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
ERROR tests/test_caldav.py::TestForServerXandikos::testSearchSortTodo - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testWrongAuthType - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testCreateChildParent - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testSetDue - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testCreateJournalListAndJournalEntry - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodos - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testSearchCompType - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoDatesearch - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoCompletion - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoRecurringCompleteThisandfuture - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testUnicodeEvent - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testSetCalendarProperties - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_caldav.py::TestForServerXandikos::testObjects - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
= 8 failed, 788 passed, 60 skipped, 1 xpassed, 13 errors in 944.85s (0:15:44) ==</pre>

python313Packages.executorch
<pre>  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, _ruamel_yaml, markupsafe._speedups, _brotli, backports.zstd._zstd, charset_normalizer.md, charset_normalizer.cd, requests.packages.charset_normalizer.md, requests.packages.chardet.md, requests.packages.charset_normalizer.cd, requests.packages.chardet.cd, pyarrow.lib, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pyarrow._compute, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, PIL._imaging, PIL._imagingft, psutil._psutil_linux, sentencepiece._sentencepiece, lz4._version, lz4.frame._frame, pyarrow._parquet, pyarrow._fs, pyarrow._azurefs, pyarrow._hdfs, pyarrow._gcsfs, pyarrow._s3fs, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, _cffi_backend, frozenlist._frozenlist, xxhash._xxhash, pyarrow._acero, pyarrow._csv, pyarrow._json, pyarrow._substrait, pyarrow._dataset, pyarrow._dataset_orc, pyarrow._parquet_encryption, pyarrow._dataset_parquet_encryption, pyarrow._dataset_parquet, regex._regex, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, scipy._lib._uarray._uarray, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.signal._sigtools, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._batched_linalg, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.spatial._ckdtree, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation_cy, scipy.spatial.transform._rigid_transform_cy, scipy.interpolate._fitpack, scipy.interpolate._dfitpack, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.ndimage._nd_image, scipy.ndimage._rank_filter_1d, _ni_label, scipy.ndimage._ni_label, scipy.signal._sosfilt, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._stats_pythran, scipy.stats._levy_stable.levyst, scipy.stats._ansari_swilk_statistics, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._rcont.rcont, scipy.stats._qmvnt_cy, scipy.signal._peak_finding_utils, c3bzcynmkqoxyq7ylskb5wbjx4oonbwku3kqmcsshqd4avzu74dp.kernel, cwycng7jgyfbty5zbqtna3xry5mkzgc36dpzm634hfcpg424ckzq.kernel, clq2ayhhoulcjl2ieolmpyligstozffivggunvmfckgfndw7hcfu.kernel, crc5szko6immexkyna26yh3gdy2orvcvtcjdyphibbpbq2y6dxtm.kernel, czqs2qbgpa2vkmcfy5n4zkspxmdqgkluemwdi6piican7nt7sakd.kernel (total: 200)
/nix/store/lhcgf2mgd9xpwbffvpvfcdmd7i8amjjp-pytest-check-hook/nix-support/setup-hook: line 23: 679959 Segmentation fault         (core dumped) /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.caldav
<pre>ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_offset_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_calendar_and_event_from_vobject - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_event_from_ical - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_set_due - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_task_list_and_todo - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_caldav.py::TestForServerXandikos::testSchedulingMailboxes - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-90...
ERROR tests/test_caldav.py::TestForServerXandikos::testFindCalendarOwner - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-90...
ERROR tests/test_caldav.py::TestForServerXandikos::testAddOrphanedRecurrence - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-91...
ERROR tests/test_caldav.py::TestForServerXandikos::testPrincipal - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-93...
ERROR tests/test_caldav.py::TestForServerXandikos::testMultiGet - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-95...
ERROR tests/test_caldav.py::TestForServerXandikos::testCreateEventFromiCal[Calendar] - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-95...
ERROR tests/test_caldav.py::TestForServerXandikos::testAlarm - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-96...
ERROR tests/test_caldav.py::TestForServerXandikos::testObjectBySyncToken - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-97...
ERROR tests/test_caldav.py::TestForServerXandikos::testSync - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-97...
ERROR tests/test_caldav.py::TestForServerXandikos::testLoadEvent - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-98...
ERROR tests/test_caldav.py::TestForServerXandikos::testCopyEvent - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-98...
ERROR tests/test_caldav.py::TestForServerXandikos::testCreateCalendarAndEventFromVobject - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-98...
ERROR tests/test_caldav.py::TestForServerXandikos::testGetSupportedComponents - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-99...
ERROR tests/test_caldav.py::TestForServerXandikos::testSearchEvent - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-99...
= 16 failed, 735 passed, 59 skipped, 1 xpassed, 59 errors in 951.49s (0:15:51) =</pre>

python314Packages.osc-lib
<pre> - Worker 4 (54 tests) =&gt; 0:00:00.028076
 - Worker 5 (8 tests) =&gt; 0:00:00.002602
 - Worker 6 (6 tests) =&gt; 0:00:00.011161
 - Worker 7 (22 tests) =&gt; 0:00:00.009801
 - Worker 8 (11 tests) =&gt; 0:00:00.009260
 - Worker 9 (6 tests) =&gt; 0:00:00.005542
 - Worker 10 (5 tests) =&gt; 0:00:00.008837
 - Worker 11 (4 tests) =&gt; 0:00:00.004682
 - Worker 12 (20 tests) =&gt; 0:00:00.051092
 - Worker 13 (5 tests) =&gt; 0:00:00.007534
 - Worker 14 (8 tests) =&gt; 0:00:00.003070
 - Worker 15 (6 tests) =&gt; 0:00:00.036277
 - Worker 16 (15 tests) =&gt; 0:00:00.005786
 - Worker 17 (4 tests) =&gt; 0:00:00.004797
 - Worker 18 (2 tests) =&gt; 0:00:00.000828
 - Worker 19 (2 tests) =&gt; 0:00:00.007203
 - Worker 20 (2 tests) =&gt; 0:00:00.000507
 - Worker 21 (4 tests) =&gt; 0:00:00.048344
 - Worker 22 (2 tests) =&gt; 0:00:00.002407
 - Worker 23 (8 tests) =&gt; 0:00:00.023159</pre>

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
