From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalld: fix CVE-2026-4948
Date: Tue, 31 Mar 2026 13:08:33 +0000
Message-ID: <505344.c4162528016@nixpkgs.nixlore.dev>
In-Reply-To: <505344@nixpkgs.nixlore.dev>
References: <505344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505344#issuecomment-4162528016
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505344 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`87387903aa47045c1d31e9c6e18d1685d9e592d1`](https://github.com/NixOS/nixpkgs/commit/87387903aa47045c1d31e9c6e18d1685d9e592d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87387903aa47045c1d31e9c6e18d1685d9e592d1..pull/505344/head))
Merge: [`890da9435fc8527547c08f244c5daf7dfc15955e`](https://github.com/NixOS/nixpkgs/commit/890da9435fc8527547c08f244c5daf7dfc15955e)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23798748446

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
