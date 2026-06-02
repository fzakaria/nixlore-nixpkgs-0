From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewalld: add reload triggers for config file changes
Date: Tue, 02 Jun 2026 11:22:54 +0000
Message-ID: <524004.c4601886383@nixpkgs.nixlore.dev>
In-Reply-To: <524004@nixpkgs.nixlore.dev>
References: <524004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524004#issuecomment-4601886383
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524004 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`84160ddeb87005ca31b58ea0c55c9c7241d1eb77`](https://github.com/NixOS/nixpkgs/commit/84160ddeb87005ca31b58ea0c55c9c7241d1eb77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84160ddeb87005ca31b58ea0c55c9c7241d1eb77..pull/524004/head))
Merge: [`84e5524c2ef8da3305fb07a46e7e73e68baea300`](https://github.com/NixOS/nixpkgs/commit/84e5524c2ef8da3305fb07a46e7e73e68baea300)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/26816281081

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
