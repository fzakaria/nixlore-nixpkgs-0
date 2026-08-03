From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Mon, 03 Aug 2026 21:21:00 +0000
Message-ID: <547607.c5171867271@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5171867271
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547607`
Commit: [`d8af16092efce669b9cae5b64c91d6d728959167`](https://github.com/NixOS/nixpkgs/commit/d8af16092efce669b9cae5b64c91d6d728959167) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8af16092efce669b9cae5b64c91d6d728959167..pull/547607/head))
Merge: [`3f439b6fd27a5adc6002630a3b9dad1300d48087`](https://github.com/NixOS/nixpkgs/commit/3f439b6fd27a5adc6002630a3b9dad1300d48087)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/30853939443/attempts/1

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
