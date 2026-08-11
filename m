From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 12:41:40 +0000
Message-ID: <547607.c5253301606@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5253301606
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 547607`
Commit: [`630853792e56319635bece296cf8abb86e03729e`](https://github.com/NixOS/nixpkgs/commit/630853792e56319635bece296cf8abb86e03729e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/630853792e56319635bece296cf8abb86e03729e..pull/547607/head))
Merge: [`585637a1eb8f57bc8126f229fb1cabc9384ca912`](https://github.com/NixOS/nixpkgs/commit/585637a1eb8f57bc8126f229fb1cabc9384ca912)

Triggered by @06kellyjac (9866621)
Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/31492081110/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 10 packages built:

- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
- rahasher
- romm

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 10 packages built:

- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
- rahasher
- romm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
