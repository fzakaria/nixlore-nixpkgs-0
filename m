From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] strongswan: 6.1.0 -> 6.2.0
Date: Tue, 08 Dec 2026 02:18:19 +0000
Message-ID: <599040.c7503182240@nixpkgs.nixlore.dev>
In-Reply-To: <599040@nixpkgs.nixlore.dev>
References: <599040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599040#issuecomment-7503182240
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 599040`
Commit: [`b1583740b8bb9e76cdeb79af2db7675d82a095e0`](https://github.com/NixOS/nixpkgs/commit/b1583740b8bb9e76cdeb79af2db7675d82a095e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1583740b8bb9e76cdeb79af2db7675d82a095e0..pull/599040/head))
Merge: [`75eec7cac4e027ff747443c14049ec228843162e`](https://github.com/NixOS/nixpkgs/commit/75eec7cac4e027ff747443c14049ec228843162e)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/47965043502/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- kdePackages.plasma-mobile
:white_check_mark: 8 packages built:

- kdePackages.plasma-nm
- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- kdePackages.plasma-setup

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- kdePackages.plasma-mobile
:white_check_mark: 8 packages built:

- kdePackages.plasma-nm
- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- kdePackages.plasma-setup
