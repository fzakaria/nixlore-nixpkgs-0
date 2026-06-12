From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Fri, 12 Jun 2026 07:49:53 +0000
Message-ID: <509812.c4688845292@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4688845292
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509812 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`cd8129ea8029c9ae334918004c8aa5a3ccf2df8d`](https://github.com/NixOS/nixpkgs/commit/cd8129ea8029c9ae334918004c8aa5a3ccf2df8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd8129ea8029c9ae334918004c8aa5a3ccf2df8d..pull/509812/head))
Merge: [`cf56e18d8d1c6b33395fb96d4bfbe1abd11bd72d`](https://github.com/NixOS/nixpkgs/commit/cf56e18d8d1c6b33395fb96d4bfbe1abd11bd72d)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27402089851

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

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
