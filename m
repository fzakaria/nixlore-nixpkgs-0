From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine-full: 12.2.0 -> 12.3.0
Date: Tue, 19 May 2026 00:57:40 +0000
Message-ID: <521712.c4483532697@nixpkgs.nixlore.dev>
In-Reply-To: <521712@nixpkgs.nixlore.dev>
References: <521712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521712#issuecomment-4483532697
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521712 -p limine -p limine.passthru.tests`
Commit: [`c7089ae00b13b11347c307a69e4df9c0ecba4af1`](https://github.com/NixOS/nixpkgs/commit/c7089ae00b13b11347c307a69e4df9c0ecba4af1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7089ae00b13b11347c307a69e4df9c0ecba4af1..pull/521712/head))
Merge: [`f9ffd6b8e2b1d165fc328aa7c639af2849937542`](https://github.com/NixOS/nixpkgs/commit/f9ffd6b8e2b1d165fc328aa7c639af2849937542)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/26069324506

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- limine
- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

  :white_check_mark: 1 package built:

- limine
