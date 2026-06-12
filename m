From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Fri, 12 Jun 2026 08:11:26 +0000
Message-ID: <509812.c4689011048@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4689011048
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509812 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`04b8fdb00ae629dd25e7326bf6095f7915f8a3a1`](https://github.com/NixOS/nixpkgs/commit/04b8fdb00ae629dd25e7326bf6095f7915f8a3a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04b8fdb00ae629dd25e7326bf6095f7915f8a3a1..pull/509812/head))
Merge: [`5b8ad7ac2aec5e3b5b713785f1947e144fe74214`](https://github.com/NixOS/nixpkgs/commit/5b8ad7ac2aec5e3b5b713785f1947e144fe74214)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27403068208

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
