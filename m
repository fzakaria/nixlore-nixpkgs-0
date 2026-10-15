From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phpPackages.castor: 1.5.0 -> 1.8.1; phpPackages.castor: mark broken on php < 8.4
Date: Thu, 15 Oct 2026 16:15:18 +0000
Message-ID: <574504.c6196750337@nixpkgs.nixlore.dev>
In-Reply-To: <574504@nixpkgs.nixlore.dev>
References: <574504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574504#issuecomment-6196750337
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 574504`
Commit: [`8293e5015dd0efb7cb3f99c7d9e87759770f7eab`](https://github.com/NixOS/nixpkgs/commit/8293e5015dd0efb7cb3f99c7d9e87759770f7eab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8293e5015dd0efb7cb3f99c7d9e87759770f7eab..pull/574504/head))
Merge: [`3fda6298a2c59d46185496334977d50b11f84533`](https://github.com/NixOS/nixpkgs/commit/3fda6298a2c59d46185496334977d50b11f84533)

Triggered by @piotrkwiecinski (2151333)
Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/38766661925/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- php82Packages.castor
- php83Packages.castor
:white_check_mark: 3 packages built:

- php86Packages.castor
- phpPackages.castor (php84Packages.castor)
- php85Packages.castor

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- php82Packages.castor
- php83Packages.castor
:white_check_mark: 3 packages built:

- phpPackages.castor (php84Packages.castor)
- php86Packages.castor
- php85Packages.castor

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- php82Packages.castor
- php83Packages.castor
:x: 3 packages failed to build:

- phpPackages.castor (php84Packages.castor)
- php85Packages.castor
- php86Packages.castor
