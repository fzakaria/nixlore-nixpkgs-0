From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] python313Packages.textfsm: 1.1.3 -> 2.1.0
Date: Tue, 22 Jul 2025 09:14:30 +0000
Message-ID: <427379.c3101806593@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379#issuecomment-3101806593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427379`
Commit: `e091de9f6ca2ae8903c30a586543cc6aee2f8a9f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist

  :white_check_mark: 79 packages built:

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
- python313Packages.napalm
- python313Packages.napalm.dist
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

  :x: 2 packages failed to build:

- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist

  :white_check_mark: 79 packages built:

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
- python313Packages.napalm
- python313Packages.napalm.dist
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

  :x: 6 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 70 packages built:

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
- python313Packages.napalm
- python313Packages.napalm.dist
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

  :x: 6 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 70 packages built:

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
- python313Packages.napalm
- python313Packages.napalm.dist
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

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/zkaa2crvddx4cvbclym818arv5rgk4my-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/w0x45nm7as31jd0lcjzz4mk1372vdflk-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/w0x45nm7as31jd0lcjzz4mk1372vdflk-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>

---

Error logs: `aarch64-linux`

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/hrn3h0fkalmmqcw7i3f4q6c4y631y1kc-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/s7pvmg9l9fcq3glpicl0dq74js26c10s-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/s7pvmg9l9fcq3glpicl0dq74js26c10s-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>

---

Error logs: `x86_64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.31s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.41s call     tests/unit/test_unit.py::test_for_params
0.34s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.20s call     tests/test_fixtures.py::test_ansible_adhoc
0.12s call     tests/test_fixtures.py::test_ansible_module
0.11s call     tests/test_fixtures.py::test_localhost
0.06s call     tests/test_host_manager.py::test_host_manager_len[True]
0.06s call     tests/test_params.py::test_plugin_help
0.04s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.04s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.04s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 2.41s ============</pre>

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/hk9dnww862njhgqxax2k9p52kh1g0zs1-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/3h32kk0pc9h4g1ylwcgik8cf4hw4h4nv-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/3h32kk0pc9h4g1ylwcgik8cf4hw4h4nv-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.23s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.33s call     tests/unit/test_unit.py::test_for_params
0.25s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.10s call     tests/test_fixtures.py::test_ansible_adhoc
0.06s call     tests/test_fixtures.py::test_ansible_module
0.06s call     tests/test_fixtures.py::test_localhost
0.03s call     tests/test_host_manager.py::test_host_manager_len[True]
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.02s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.02s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.02s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 1.50s ============</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.14s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.33s call     tests/unit/test_unit.py::test_for_params
0.17s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.10s call     tests/test_fixtures.py::test_ansible_adhoc
0.07s call     tests/test_fixtures.py::test_ansible_module
0.07s call     tests/test_fixtures.py::test_localhost
0.04s call     tests/test_host_manager.py::test_host_manager_len[True]
0.04s call     tests/test_params.py::test_plugin_help
0.03s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.03s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 1.48s ============</pre>

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/4wgaq2h8q64liyycnv23xb0mjpwfqzhv-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/m6qvh1isa7wavb0m36666cs9ls7abkqw-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/m6qvh1isa7wavb0m36666cs9ls7abkqw-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.35s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.66s call     tests/unit/test_unit.py::test_for_params
0.40s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.12s call     tests/test_fixtures.py::test_ansible_adhoc
0.09s call     tests/test_fixtures.py::test_localhost
0.09s call     tests/test_fixtures.py::test_ansible_module
0.07s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.05s call     tests/test_host_manager.py::test_host_manager_len[True]
0.05s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.05s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.05s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 2.84s ============</pre>
