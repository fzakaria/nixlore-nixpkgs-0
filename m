From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nftables: fix version & modernize
Date: Sat, 25 Jul 2026 02:59:38 +0000
Message-ID: <545471.c5076564430@nixpkgs.nixlore.dev>
In-Reply-To: <545471@nixpkgs.nixlore.dev>
References: <545471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545471#issuecomment-5076564430
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545471 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`c40e052b8e3989dd4c6d3883c315ad886d74ca77`](https://github.com/NixOS/nixpkgs/commit/c40e052b8e3989dd4c6d3883c315ad886d74ca77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c40e052b8e3989dd4c6d3883c315ad886d74ca77..pull/545471/head))
Merge: [`fe9c4f8354a17c076d75533d8e67fb7817346cb7`](https://github.com/NixOS/nixpkgs/commit/fe9c4f8354a17c076d75533d8e67fb7817346cb7)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/30141211716/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-linux`
:x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
:white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
