From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tempest: 46.0.0 -> 46.1.1
Date: Sun, 01 Mar 2026 01:23:37 +0000
Message-ID: <495317.c3978796719@nixpkgs.nixlore.dev>
In-Reply-To: <495317@nixpkgs.nixlore.dev>
References: <495317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495317#issuecomment-3978796719
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495317`
Commit: [`b37cea94737d061459b0754445dcd41e2f339983`](https://github.com/NixOS/nixpkgs/commit/b37cea94737d061459b0754445dcd41e2f339983) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b37cea94737d061459b0754445dcd41e2f339983..pull/495317/head))
Merge: [`9edf5e6d9fccf15fd313cf88099f403c998272dc`](https://github.com/NixOS/nixpkgs/commit/9edf5e6d9fccf15fd313cf88099f403c998272dc)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22532936288

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 107 packages built:

- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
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
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- rucio
- rucio.dist

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.5336 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 3.2899 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.626451
 - Worker 1 (100 tests) =&gt; 0:00:00.602260
 - Worker 2 (99 tests) =&gt; 0:00:01.533620
 - Worker 3 (99 tests) =&gt; 0:00:00.615984</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 107 packages built:

- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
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
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- rucio
- rucio.dist

---

Error logs: `aarch64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.3127 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 2.1835 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.336209
 - Worker 1 (100 tests) =&gt; 0:00:00.301220
 - Worker 2 (99 tests) =&gt; 0:00:01.306945
 - Worker 3 (99 tests) =&gt; 0:00:00.319680</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 105 packages failed to build:

- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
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
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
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
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- rucio
- rucio.dist

  :white_check_mark: 4 packages built:

- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---

Error logs: `aarch64-darwin`

python313Packages.dogpile-cache
<pre>  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
    raise exception
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
    res = hook_impl.function(*args)
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/python.py&quot;, line 166, in pytest_pyfunc_call
    result = testfunction(**testargs)
  File &quot;/nix/build/nix-4766-3051347055/dogpile_cache-1.5.0/dogpile/testing/fixtures.py&quot;, line 151, in test_region_set_multiple_values
    eq_(values[&quot;key1&quot;], reg.get(&quot;key1&quot;))
    ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-4766-3051347055/dogpile_cache-1.5.0/dogpile/testing/assertions.py&quot;, line 8, in eq_
    assert a == b, msg or &quot;%r != %r&quot; % (a, b)
           ^^^^^^
AssertionError: &#x27;value1&#x27; != &lt;dogpile.cache.api.NoValue object&gt;
=========================== short test summary info ============================
FAILED tests/cache/test_dbm_backend.py::DBMBackendConditionTest::test_region_set_get_value - AssertionError: &lt;dogpile.cache.api.NoValue object&gt; != &#x27;some value&#x27;
FAILED tests/cache/test_dbm_backend.py::DBMBackendConditionTest::test_region_set_multiple_values - AssertionError: &#x27;value1&#x27; != &lt;dogpile.cache.api.NoValue object&gt;
============ 2 failed, 428 passed, 710 skipped in 73.21s (0:01:13) =============</pre>

python314Packages.dogpile-cache
<pre>  File &quot;/nix/store/kkvwvkgj0msavcsknr2arx2ahqmi81qq-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kkvwvkgj0msavcsknr2arx2ahqmi81qq-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
    raise exception
  File &quot;/nix/store/kkvwvkgj0msavcsknr2arx2ahqmi81qq-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
    res = hook_impl.function(*args)
  File &quot;/nix/store/l2j6ypm02kmd48rf9hwrhg4x9lj4swyi-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/python.py&quot;, line 166, in pytest_pyfunc_call
    result = testfunction(**testargs)
  File &quot;/nix/build/nix-4766-3051347058/dogpile_cache-1.5.0/dogpile/testing/fixtures.py&quot;, line 145, in test_region_set_get_value
    eq_(reg.get(some_key), &quot;some value&quot;)
    ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-4766-3051347058/dogpile_cache-1.5.0/dogpile/testing/assertions.py&quot;, line 8, in eq_
    assert a == b, msg or &quot;%r != %r&quot; % (a, b)
           ^^^^^^
AssertionError: &lt;dogpile.cache.api.NoValue object&gt; != &#x27;some value&#x27;
=========================== short test summary info ============================
FAILED tests/cache/test_dbm_backend.py::DBMBackendNoLockTest::test_backend_delete - AssertionError: b&#x27;some value&#x27; != &lt;dogpile.cache.api.NoValue object&gt;
FAILED tests/cache/test_dbm_backend.py::DBMBackendNoLockTest::test_region_set_get_value - AssertionError: &lt;dogpile.cache.api.NoValue object&gt; != &#x27;some value&#x27;
======= 2 failed, 422 passed, 710 skipped, 6 errors in 74.27s (0:01:14) ========</pre>
