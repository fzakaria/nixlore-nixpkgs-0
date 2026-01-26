From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update OpenStack packages
Date: Mon, 26 Jan 2026 16:01:24 +0000
Message-ID: <483651.c3800364305@nixpkgs.nixlore.dev>
In-Reply-To: <483651@nixpkgs.nixlore.dev>
References: <483651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483651#issuecomment-3800364305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :x: 18 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python314Packages.papis
- python314Packages.papis.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.virtualenvwrapper
- python314Packages.virtualenvwrapper.dist

  :white_check_mark: 249 packages built:

- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- fromager
- fromager.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- localstack
- localstack.dist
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
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.concord232
- python313Packages.concord232.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.e3-core
- python313Packages.e3-core.dist
- python313Packages.e3-testsuite
- python313Packages.e3-testsuite.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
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
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pyeclib
- python313Packages.pyeclib.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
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
- python313Packages.qiskit
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.swift
- python313Packages.swift.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist
- python314Packages.bandit
- python314Packages.bandit.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.concord232
- python314Packages.concord232.dist
- python314Packages.doc8
- python314Packages.doc8.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.e3-core
- python314Packages.e3-core.dist
- python314Packages.e3-testsuite
- python314Packages.e3-testsuite.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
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
- python314Packages.plux
- python314Packages.plux.dist
- python314Packages.pyeclib
- python314Packages.pyeclib.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pynx584
- python314Packages.pynx584.dist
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
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qiskit
- python314Packages.qiskit-aer
- python314Packages.qiskit-aer.dist
- python314Packages.qiskit.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stevedore
- python314Packages.stevedore.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.swift
- python314Packages.swift.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.tern
- python314Packages.tern.dist
- reno
- reno.dist
- rucio
- rucio.dist
- tests.home-assistant-component-tests.concord232
- tests.home-assistant-component-tests.nx584

---

Error logs: `x86_64-linux`

papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/x3lycr35nb419cfrizd6ddds2k6h2l3z-python3.13-stevedore-5.6.0/lib/python3.13/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 225 passed, 5 skipped, 1 deselected, 9 xfailed, 12 warnings in 20.17s =</pre>

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2744 tests in 21.3007 sec.
 - Passed: 2742
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 66.9677 sec.

==============
Worker Balance
==============
 - Worker 0 (626 tests) =&gt; 0:00:16.428927
 - Worker 1 (768 tests) =&gt; 0:00:20.153689
 - Worker 2 (665 tests) =&gt; 0:00:18.297088
 - Worker 3 (685 tests) =&gt; 0:00:15.477556</pre>
