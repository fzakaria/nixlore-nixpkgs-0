From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalld-gui: fix firewall-{applet,config}
Date: Fri, 19 Jun 2026 03:39:58 +0000
Message-ID: <533173.c4748300606@nixpkgs.nixlore.dev>
In-Reply-To: <533173@nixpkgs.nixlore.dev>
References: <533173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533173#issuecomment-4748300606
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533173 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`ca5c018649d7ac20ed22c659c1672bafa33c7bc7`](https://github.com/NixOS/nixpkgs/commit/ca5c018649d7ac20ed22c659c1672bafa33c7bc7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca5c018649d7ac20ed22c659c1672bafa33c7bc7..pull/533173/head))
Merge: [`2bb5dde1a42b9767bc66326064d2a3a61483a5de`](https://github.com/NixOS/nixpkgs/commit/2bb5dde1a42b9767bc66326064d2a3a61483a5de)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27803764336/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-linux`
:x: 3 packages failed to build:

- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
:white_check_mark: 1 package built:

- firewalld
