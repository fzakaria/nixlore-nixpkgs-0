From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 13 Mar 2026 15:18:58 +0000
Message-ID: <499574.c4055940103@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4055940103
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499574 --package nixosTests.containers-reloadable --package nixosTests.containers-imperative --package nixosTests.containers-ip --package nixosTests.containers-portforward --package nixosTests.containers-unified-hierarchy --package nixosTests.containers-ephemeral --package nixosTests.containers-bridge --package nixosTests.containers-restart_networking --package nixosTests.containers-extra_veth --package nixosTests.containers-custom-pkgs --package nixosTests.containers-hosts --package nixosTests.containers-names --package nixosTests.containers-nested --package nixosTests.containers-physical_interfaces --package nixosTests.containers-tmpfs --package nixosTests.containers-require-bind-mounts --package nixosTests.containers-macvlans`
Commit: `ae21382ad4e82211d139055591fd6b6ce847005b`

---
### `x86_64-linux`

  :white_check_mark: 17 tests built:

- nixosTests.containers-bridge
- nixosTests.containers-custom-pkgs
- nixosTests.containers-ephemeral
- nixosTests.containers-extra_veth
- nixosTests.containers-hosts
- nixosTests.containers-imperative
- nixosTests.containers-ip
- nixosTests.containers-macvlans
- nixosTests.containers-names
- nixosTests.containers-nested
- nixosTests.containers-physical_interfaces
- nixosTests.containers-portforward
- nixosTests.containers-reloadable
- nixosTests.containers-require-bind-mounts
- nixosTests.containers-restart_networking
- nixosTests.containers-tmpfs
- nixosTests.containers-unified-hierarchy
