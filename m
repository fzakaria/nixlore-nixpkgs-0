From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalld: remove -gui only files
Date: Wed, 17 Jun 2026 12:35:33 +0000
Message-ID: <532655.c4730163798@nixpkgs.nixlore.dev>
In-Reply-To: <532655@nixpkgs.nixlore.dev>
References: <532655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532655#issuecomment-4730163798
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532655 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`31cd69e9e28204ce03a7e7b5692bdf43065169da`](https://github.com/NixOS/nixpkgs/commit/31cd69e9e28204ce03a7e7b5692bdf43065169da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31cd69e9e28204ce03a7e7b5692bdf43065169da..pull/532655/head))
Merge: [`cf5dcc79202a9fef8e39134294edb9376dfbedfa`](https://github.com/NixOS/nixpkgs/commit/cf5dcc79202a9fef8e39134294edb9376dfbedfa)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27689075634/attempts/1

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
