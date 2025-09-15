From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ncclient: cleanup, fix hash
Date: Mon, 15 Sep 2025 15:37:02 +0000
Message-ID: <443164.c3292805860@nixpkgs.nixlore.dev>
In-Reply-To: <443164@nixpkgs.nixlore.dev>
References: <443164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443164#issuecomment-3292805860
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443164`
Commit: `c11b537fdaefb03960812149ed37c88512081664`

---
### `x86_64-linux`

  :white_check_mark: 80 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.ncclient
- python312Packages.ncclient.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.ncclient
- python313Packages.ncclient.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `aarch64-linux`

  :white_check_mark: 80 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.ncclient
- python312Packages.ncclient.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.ncclient
- python313Packages.ncclient.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `x86_64-darwin`

  :white_check_mark: 74 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.ncclient
- python312Packages.ncclient.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.ncclient
- python313Packages.ncclient.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `aarch64-darwin`

  :white_check_mark: 74 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.ncclient
- python312Packages.ncclient.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.ncclient
- python313Packages.ncclient.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
