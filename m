From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] sing-box: allow empty settings
Date: Fri, 19 Jun 2026 04:27:07 +0000
Message-ID: <533179.c4748486609@nixpkgs.nixlore.dev>
In-Reply-To: <533179@nixpkgs.nixlore.dev>
References: <533179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533179#issuecomment-4748486609
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533179 -p sing-box -p nixosTests.sing-box`
Commit: [`675d6570606f4eeff6d6e89fda4d3753d5fcede0`](https://github.com/NixOS/nixpkgs/commit/675d6570606f4eeff6d6e89fda4d3753d5fcede0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/675d6570606f4eeff6d6e89fda4d3753d5fcede0..pull/533179/head))
Merge: [`4b97ef8a4ec6993f92593a079b1327685b0389bb`](https://github.com/NixOS/nixpkgs/commit/4b97ef8a4ec6993f92593a079b1327685b0389bb)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27805193461/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- nixosTests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:x: 1 package failed to build:

- nixosTests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sing-box
