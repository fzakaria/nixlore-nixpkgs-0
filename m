From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quassel: adopt, migrate to qt6, re-introduce KDE Frameworks support
Date: Fri, 02 Oct 2026 14:03:19 +0000
Message-ID: <566866.c5954164137@nixpkgs.nixlore.dev>
In-Reply-To: <566866@nixpkgs.nixlore.dev>
References: <566866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566866#issuecomment-5954164137
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 566866`
Commit: [`6ec626ed16fd64087b93a47d35fb7e3248a9ef34`](https://github.com/NixOS/nixpkgs/commit/6ec626ed16fd64087b93a47d35fb7e3248a9ef34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ec626ed16fd64087b93a47d35fb7e3248a9ef34..pull/566866/head))
Merge: [`ea939f1ccfdc812fd47448be2b69bd365df0f775`](https://github.com/NixOS/nixpkgs/commit/ea939f1ccfdc812fd47448be2b69bd365df0f775)

Triggered by @novalkun (43009254)
Logs: https://github.com/novalkun/nixpkgs-review-gha/actions/runs/37014490679/attempts/2

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- nixpkgs-manual
- quasselDaemon
- quasselClient
- quassel

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- nixpkgs-manual
- quasselDaemon
- quasselClient
- quassel

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- quassel
- quasselClient
:white_check_mark: 2 packages built:

- nixpkgs-manual
- quasselDaemon
