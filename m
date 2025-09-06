From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pyspnego: 0.11.2 -> 0.12.0
Date: Sat, 06 Sep 2025 21:37:06 +0000
Message-ID: <440724.c3263235329@nixpkgs.nixlore.dev>
In-Reply-To: <440724@nixpkgs.nixlore.dev>
References: <440724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440724#issuecomment-3263235329
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440724`
Commit: `672e1f3124728cf592d564bb1dd8b564d115c02f`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- aws-adfs (python313Packages.aws-adfs)
- aws-adfs.dist (python313Packages.aws-adfs.dist)
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python312Packages.aws-adfs
- python312Packages.aws-adfs.dist
- python312Packages.pyinfra
- python312Packages.pyinfra.dist
- python312Packages.trino-python-client
- python312Packages.trino-python-client.dist
- python313Packages.trino-python-client
- python313Packages.trino-python-client.dist
- wapiti
- wapiti.dist

  :white_check_mark: 178 packages built:

- atomic-operator
- atomic-operator.dist
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- conkeyscan
- conkeyscan.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- knowsmore
- knowsmore.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- nagstamon
- nagstamon.dist
- netexec
- netexec.dist
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.atlassian-python-api
- python312Packages.atlassian-python-api.dist
- python312Packages.dirsearch
- python312Packages.dirsearch.dist
- python312Packages.exchangelib
- python312Packages.exchangelib.dist
- python312Packages.httpie-ntlm
- python312Packages.httpie-ntlm.dist
- python312Packages.httpx-ntlm
- python312Packages.httpx-ntlm.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.presto-python-client
- python312Packages.presto-python-client.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python312Packages.pyspnego
- python312Packages.pyspnego.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-tds
- python312Packages.python-tds.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.pywinrm
- python312Packages.pywinrm.dist
- python312Packages.requests-credssp
- python312Packages.requests-credssp.dist
- python312Packages.requests-kerberos
- python312Packages.requests-kerberos.dist
- python312Packages.requests-ntlm
- python312Packages.requests-ntlm.dist
- python312Packages.smbprotocol
- python312Packages.smbprotocol.dist
- python313Packages.atlassian-python-api
- python313Packages.atlassian-python-api.dist
- python313Packages.dirsearch
- python313Packages.dirsearch.dist
- python313Packages.exchangelib
- python313Packages.exchangelib.dist
- python313Packages.httpie-ntlm
- python313Packages.httpie-ntlm.dist
- python313Packages.httpx-ntlm
- python313Packages.httpx-ntlm.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.presto-python-client
- python313Packages.presto-python-client.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- python313Packages.pyspnego
- python313Packages.pyspnego.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- python313Packages.python-tds
- python313Packages.python-tds.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.pywinrm
- python313Packages.pywinrm.dist
- python313Packages.requests-credssp
- python313Packages.requests-credssp.dist
- python313Packages.requests-kerberos
- python313Packages.requests-kerberos.dist
- python313Packages.requests-ntlm
- python313Packages.requests-ntlm.dist
- python313Packages.smbprotocol
- python313Packages.smbprotocol.dist
- sccmhunter
- sccmhunter.dist
- trevorspray
- trevorspray.dist

---

Error logs: `x86_64-linux`

aws-adfs
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built aws_adfs-2.12.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_adfs-2.12.0...OK
Repacking wheel as ./aws_adfs-2.12.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_adfs-2.12.0-py3-none-any.whl
  - fido2&lt;2.0,&gt;=1.0 not satisfied by version 2.0.0
  - lxml&lt;6.0,&gt;=4.9 not satisfied by version 6.0.0</pre>

pyinfra
<pre>adding &#x27;tests/test_connectors/test_local.py&#x27;
adding &#x27;tests/test_connectors/test_ssh.py&#x27;
adding &#x27;tests/test_connectors/test_sshuserclient.py&#x27;
adding &#x27;tests/test_connectors/test_terraform.py&#x27;
adding &#x27;tests/test_connectors/test_util.py&#x27;
adding &#x27;tests/test_connectors/test_vagrant.py&#x27;
adding &#x27;pyinfra-3.4.1.dist-info/METADATA&#x27;
adding &#x27;pyinfra-3.4.1.dist-info/WHEEL&#x27;
adding &#x27;pyinfra-3.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;pyinfra-3.4.1.dist-info/top_level.txt&#x27;
adding &#x27;pyinfra-3.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pyinfra-3.4.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyinfra-3.4.1-py2.py3-none-any.whl
  - paramiko&lt;4,&gt;=2.7 not satisfied by version 4.0.0</pre>

python312Packages.trino-python-client
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: trino
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/l912a8jczv7c7ig3q2asbyz524ya3bgj-python3.12-trino-python-client-0.334.0/lib/python3.12/site-packages/trino/__init__.py&quot;, line 13, in &lt;module&gt;
    from . import client
  File &quot;/nix/store/l912a8jczv7c7ig3q2asbyz524ya3bgj-python3.12-trino-python-client-0.334.0/lib/python3.12/site-packages/trino/client.py&quot;, line 68, in &lt;module&gt;
    import lz4.block
ModuleNotFoundError: No module named &#x27;lz4&#x27;</pre>

python313Packages.trino-python-client
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/zaykb8jpm8jr40s22i21vqibwkvlp1b4-python3.13-trino-python-client-0.334.0/lib/python3.13/site-packages/trino/__init__.py&quot;, line 13, in &lt;module&gt;
    from . import client
  File &quot;/nix/store/zaykb8jpm8jr40s22i21vqibwkvlp1b4-python3.13-trino-python-client-0.334.0/lib/python3.13/site-packages/trino/client.py&quot;, line 68, in &lt;module&gt;
    import lz4.block
ModuleNotFoundError: No module named &#x27;lz4&#x27;</pre>

wapiti
<pre>        &lt;textarea&gt;
        &lt;/noscript&gt;
        &lt;/body&gt;
        &lt;/html&gt;&quot;&quot;&quot;

&gt;       assert get_context_list(html, &quot;injection&quot;) == [
            {&quot;non_exec_parent&quot;: &quot;noscript&quot;, &quot;parent&quot;: &quot;textarea&quot;, &quot;type&quot;: &quot;comment&quot;}
        ]
E       AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;: &#x27;comment&#x27;}]
E
E         At index 0 diff: {&#x27;type&#x27;: &#x27;text&#x27;, &#x27;parent&#x27;: &#x27;textarea&#x27;, &#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;} != {&#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;, &#x27;parent&#x27;...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;events&#x27;: s...r&#x27;: &#x27;&quot;&#x27;, ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;:...
================ 3 failed, 239 passed, 133 deselected in 13.63s ================</pre>
