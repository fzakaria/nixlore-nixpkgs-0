From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] python313Packages.textfsm: 1.1.3 -> 2.1.0
Date: Tue, 22 Jul 2025 08:55:50 +0000
Message-ID: <427379.c3101733903@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379#issuecomment-3101733903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427379`
Commit: `8dea26e4797e6643645fe0a2d88604ec6da210ce`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist

  :white_check_mark: 77 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netmiko
- python312Packages.netmiko.dist
- python312Packages.ntc-templates
- python312Packages.ntc-templates.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.textfsm
- python312Packages.textfsm.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.textfsm
- python313Packages.textfsm.dist
- python313Packages.ttp
- python313Packages.ttp.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist

  :white_check_mark: 77 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netmiko
- python312Packages.netmiko.dist
- python312Packages.ntc-templates
- python312Packages.ntc-templates.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.textfsm
- python312Packages.textfsm.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.textfsm
- python313Packages.textfsm.dist
- python313Packages.ttp
- python313Packages.ttp.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 68 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.netmiko
- python312Packages.netmiko.dist
- python312Packages.ntc-templates
- python312Packages.ntc-templates.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.textfsm
- python312Packages.textfsm.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.textfsm
- python313Packages.textfsm.dist
- python313Packages.ttp
- python313Packages.ttp.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 68 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.netmiko
- python312Packages.netmiko.dist
- python312Packages.ntc-templates
- python312Packages.ntc-templates.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.textfsm
- python312Packages.textfsm.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.textfsm
- python313Packages.textfsm.dist
- python313Packages.ttp
- python313Packages.ttp.dist

---

Error logs: `x86_64-linux`

python313Packages.napalm
<pre>    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR napalm/base/clitools/cl_napalm_test.py
ERROR test/base/test_get_network_driver.py
ERROR test/base/test_helpers.py
ERROR test/base/test_mock_driver.py
ERROR test/base/test_napalm_test_framework.py
ERROR test/eos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/ios - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr_netconf - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/junos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxapi_plumbing - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos_ssh - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/pyiosxr/test_iosxr.py
!!!!!!!!!!!!!!!!!!! Interrupted: 14 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 14 errors in 2.69s ========================</pre>

---

Error logs: `aarch64-linux`

python313Packages.napalm
<pre>    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR napalm/base/clitools/cl_napalm_test.py
ERROR test/base/test_get_network_driver.py
ERROR test/base/test_helpers.py
ERROR test/base/test_mock_driver.py
ERROR test/base/test_napalm_test_framework.py
ERROR test/eos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/ios - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr_netconf - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/junos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxapi_plumbing - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos_ssh - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/pyiosxr/test_iosxr.py
!!!!!!!!!!!!!!!!!!! Interrupted: 14 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 14 errors in 1.88s ========================</pre>

---

Error logs: `x86_64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.32s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.73s call     tests/unit/test_unit.py::test_for_params
0.35s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.15s call     tests/test_fixtures.py::test_ansible_adhoc
0.09s call     tests/test_fixtures.py::test_ansible_module
0.09s call     tests/test_fixtures.py::test_localhost
0.06s call     tests/test_params.py::test_plugin_help
0.04s call     tests/test_host_manager.py::test_host_manager_len[True]
0.04s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.04s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.03s call     tests/test_params.py::test_report_header
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 2.50s ============</pre>

python313Packages.napalm
<pre>    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR napalm/base/clitools/cl_napalm_test.py
ERROR test/base/test_get_network_driver.py
ERROR test/base/test_helpers.py
ERROR test/base/test_mock_driver.py
ERROR test/base/test_napalm_test_framework.py
ERROR test/eos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/ios - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr_netconf - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/junos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxapi_plumbing - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos_ssh - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/pyiosxr/test_iosxr.py
!!!!!!!!!!!!!!!!!!! Interrupted: 14 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 14 errors in 4.28s ========================</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.24s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.64s call     tests/unit/test_unit.py::test_for_params
0.26s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.10s call     tests/test_fixtures.py::test_ansible_adhoc
0.07s call     tests/test_fixtures.py::test_localhost
0.06s call     tests/test_fixtures.py::test_ansible_module
0.03s call     tests/test_host_manager.py::test_host_manager_len[True]
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.03s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.03s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 1.90s ============</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.37s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
1.09s call     tests/unit/test_unit.py::test_for_params
0.43s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.26s call     tests/test_fixtures.py::test_ansible_adhoc
0.16s call     tests/test_fixtures.py::test_localhost
0.15s call     tests/test_fixtures.py::test_ansible_module
0.10s call     tests/test_host_manager.py::test_host_manager_len[True]
0.09s call     tests/test_params.py::test_plugin_help
0.07s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.07s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.06s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 3.91s ============</pre>

python313Packages.napalm
<pre>    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR napalm/base/clitools/cl_napalm_test.py
ERROR test/base/test_get_network_driver.py
ERROR test/base/test_helpers.py
ERROR test/base/test_mock_driver.py
ERROR test/base/test_napalm_test_framework.py
ERROR test/eos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/ios - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/iosxr_netconf - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/junos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxapi_plumbing - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/nxos_ssh - ModuleNotFoundError: No module named 'telnetlib'
ERROR test/pyiosxr/test_iosxr.py
!!!!!!!!!!!!!!!!!!! Interrupted: 14 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 14 errors in 2.27s ========================</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.37s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
1.06s call     tests/unit/test_unit.py::test_for_params
0.43s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.24s call     tests/test_fixtures.py::test_ansible_adhoc
0.18s call     tests/test_fixtures.py::test_ansible_module
0.16s call     tests/test_fixtures.py::test_localhost
0.09s call     tests/test_host_manager.py::test_host_manager_len[True]
0.07s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.06s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.06s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.06s call     tests/test_params.py::test_report_header
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 3.76s ============</pre>
