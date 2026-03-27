From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyspnego: 0.12.0 -> 0.12.1
Date: Fri, 27 Mar 2026 00:43:57 +0000
Message-ID: <500797.c4139255687@nixpkgs.nixlore.dev>
In-Reply-To: <500797@nixpkgs.nixlore.dev>
References: <500797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500797#issuecomment-4139255687
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500797`
Commit: [`faa7ddffcc6eca7f76d6251a21b60773fc626685`](https://github.com/NixOS/nixpkgs/commit/faa7ddffcc6eca7f76d6251a21b60773fc626685) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/faa7ddffcc6eca7f76d6251a21b60773fc626685..pull/500797/head))
Merge: [`07c9e245f18df248fda15b79969390d834703641`](https://github.com/NixOS/nixpkgs/commit/07c9e245f18df248fda15b79969390d834703641)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23624703218

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.httpie-ntlm
- python314Packages.httpie-ntlm.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 194 packages built:

- atomic-operator
- atomic-operator.dist
- aws-adfs (python313Packages.aws-adfs)
- aws-adfs.dist (python313Packages.aws-adfs.dist)
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- conkeyscan
- conkeyscan.dist
- evil-winrm-py
- evil-winrm-py.dist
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
- powerview
- powerview.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python313Packages.trino-python-client
- python313Packages.trino-python-client.dist
- python314Packages.atlassian-python-api
- python314Packages.atlassian-python-api.dist
- python314Packages.aws-adfs
- python314Packages.aws-adfs.dist
- python314Packages.dirsearch
- python314Packages.dirsearch.dist
- python314Packages.exchangelib
- python314Packages.exchangelib.dist
- python314Packages.httpx-ntlm
- python314Packages.httpx-ntlm.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.presto-python-client
- python314Packages.presto-python-client.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pypsrp
- python314Packages.pypsrp.dist
- python314Packages.pyspnego
- python314Packages.pyspnego.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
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
- python314Packages.pywinrm
- python314Packages.pywinrm.dist
- python314Packages.requests-credssp
- python314Packages.requests-credssp.dist
- python314Packages.requests-kerberos
- python314Packages.requests-kerberos.dist
- python314Packages.requests-ntlm
- python314Packages.requests-ntlm.dist
- python314Packages.smbprotocol
- python314Packages.smbprotocol.dist
- python314Packages.trino-python-client
- python314Packages.trino-python-client.dist
- sccmhunter
- sccmhunter.dist
- spraycharles
- spraycharles.dist
- trevorspray
- trevorspray.dist
- wapiti
- wapiti.dist

---

Error logs: `x86_64-linux`

python313Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/zd7ay7ahxyjv9xc2b8i6jrcygda75f4s-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/zd7ay7ahxyjv9xc2b8i6jrcygda75f4s-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/zd7ay7ahxyjv9xc2b8i6jrcygda75f4s-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/zd7ay7ahxyjv9xc2b8i6jrcygda75f4s-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.8814 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 4.5556 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:01.015932
 - Worker 1 (100 tests) =&gt; 0:00:00.862618
 - Worker 2 (99 tests) =&gt; 0:00:01.881435
 - Worker 3 (99 tests) =&gt; 0:00:00.972630</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.httpie-ntlm
- python314Packages.httpie-ntlm.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 194 packages built:

- atomic-operator
- atomic-operator.dist
- aws-adfs (python313Packages.aws-adfs)
- aws-adfs.dist (python313Packages.aws-adfs.dist)
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- conkeyscan
- conkeyscan.dist
- evil-winrm-py
- evil-winrm-py.dist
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
- powerview
- powerview.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python313Packages.trino-python-client
- python313Packages.trino-python-client.dist
- python314Packages.atlassian-python-api
- python314Packages.atlassian-python-api.dist
- python314Packages.aws-adfs
- python314Packages.aws-adfs.dist
- python314Packages.dirsearch
- python314Packages.dirsearch.dist
- python314Packages.exchangelib
- python314Packages.exchangelib.dist
- python314Packages.httpx-ntlm
- python314Packages.httpx-ntlm.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.presto-python-client
- python314Packages.presto-python-client.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pypsrp
- python314Packages.pypsrp.dist
- python314Packages.pyspnego
- python314Packages.pyspnego.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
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
- python314Packages.pywinrm
- python314Packages.pywinrm.dist
- python314Packages.requests-credssp
- python314Packages.requests-credssp.dist
- python314Packages.requests-kerberos
- python314Packages.requests-kerberos.dist
- python314Packages.requests-ntlm
- python314Packages.requests-ntlm.dist
- python314Packages.smbprotocol
- python314Packages.smbprotocol.dist
- python314Packages.trino-python-client
- python314Packages.trino-python-client.dist
- sccmhunter
- sccmhunter.dist
- spraycharles
- spraycharles.dist
- trevorspray
- trevorspray.dist
- wapiti
- wapiti.dist

---

Error logs: `aarch64-linux`

python313Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/vkaykv73ic5k5srna39rcc9l25vba9zb-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/vkaykv73ic5k5srna39rcc9l25vba9zb-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/vkaykv73ic5k5srna39rcc9l25vba9zb-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/vkaykv73ic5k5srna39rcc9l25vba9zb-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.6084 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 3.1517 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.596437
 - Worker 1 (100 tests) =&gt; 0:00:00.561293
 - Worker 2 (99 tests) =&gt; 0:00:01.534621
 - Worker 3 (99 tests) =&gt; 0:00:00.661413</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.python-tds
- python313Packages.python-tds.dist
- python314Packages.httpie-ntlm
- python314Packages.httpie-ntlm.dist
- python314Packages.python-tds
- python314Packages.python-tds.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.trino-python-client
- python314Packages.trino-python-client.dist

  :white_check_mark: 178 packages built:

- aws-adfs (python313Packages.aws-adfs)
- aws-adfs.dist (python313Packages.aws-adfs.dist)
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
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- powerview
- powerview.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python313Packages.trino-python-client
- python313Packages.trino-python-client.dist
- python314Packages.atlassian-python-api
- python314Packages.atlassian-python-api.dist
- python314Packages.aws-adfs
- python314Packages.aws-adfs.dist
- python314Packages.dirsearch
- python314Packages.dirsearch.dist
- python314Packages.exchangelib
- python314Packages.exchangelib.dist
- python314Packages.httpx-ntlm
- python314Packages.httpx-ntlm.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.presto-python-client
- python314Packages.presto-python-client.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pyspnego
- python314Packages.pyspnego.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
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
- python314Packages.pywinrm
- python314Packages.pywinrm.dist
- python314Packages.requests-credssp
- python314Packages.requests-credssp.dist
- python314Packages.requests-kerberos
- python314Packages.requests-kerberos.dist
- python314Packages.requests-ntlm
- python314Packages.requests-ntlm.dist
- python314Packages.smbprotocol
- python314Packages.smbprotocol.dist
- sccmhunter
- sccmhunter.dist
- spraycharles
- spraycharles.dist
- trevorspray
- trevorspray.dist
- wapiti
- wapiti.dist

---

Error logs: `aarch64-darwin`

python313Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/build/nix-7869-1019574127/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-tds
<pre>INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/main.py&quot;, line 314, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1159, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/build/nix-7869-1019574154/source/conftest.py&quot;, line 3, in pytest_configure
INTERNALERROR&gt;     plugin.mypy_argv.append(&quot;--check-untyped-defs&quot;)
INTERNALERROR&gt;     ^^^^^^^^^^^^^^^^
INTERNALERROR&gt; AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;mypy_argv&#x27;</pre>

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.6206 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 2.6037 sec.

==============
Worker Balance
==============
 - Worker 0 (133 tests) =&gt; 0:00:00.507346
 - Worker 1 (133 tests) =&gt; 0:00:00.552027
 - Worker 2 (132 tests) =&gt; 0:00:01.620584</pre>

python314Packages.trino-python-client
<pre>&gt;           with pytest.raises(requests.exceptions.Timeout):
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           Failed: DID NOT RAISE &lt;class &#x27;requests.exceptions.Timeout&#x27;&gt;

tests/unit/test_client.py:373: Failed
=============================== warnings summary ===============================
tests/unit/sqlalchemy/test_compiler.py::test_catalogs_create_table_with_fk
tests/unit/sqlalchemy/test_compiler.py::test_catalogs_create_table_with_unique
  /nix/build/nix-7869-1019574208/source/trino/sqlalchemy/compiler.py:190: SAWarning: Trino does not support PRIMARY KEY constraints. Constraint will be ignored.
    SAWarn(&quot;Trino does not support PRIMARY KEY constraints. Constraint will be ignored.&quot;)

tests/unit/test_client.py: 1 warning
tests/unit/test_dbapi.py: 22 warnings
  /nix/store/4wa90y4qdcb8gvh1nwvds8kyfhkdmik8-python3.14-httpretty-1.1.4/lib/python3.14/site-packages/httpretty/core.py:1080: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    now = datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_client.py::test_request_timeout - Failed: DID NOT RAISE &lt;class &#x27;requests.exceptions.Timeout&#x27;&gt;
========== 1 failed, 231 passed, 21 deselected, 25 warnings in 17.90s ==========</pre>
