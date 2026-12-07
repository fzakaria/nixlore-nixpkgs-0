From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Mon, 07 Dec 2026 08:05:41 +0000
Message-ID: <598551.c7475769713@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7475769713
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207080541.CAp1CwtuDGSD9WHsbFJk3u97PDhHE7zwAbPbxwJBxVA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 598551`
Commit: [`510dc1c64d7b752fa3a9a964cf51be729226584b`](https://github.com/NixOS/nixpkgs/commit/510dc1c64d7b752fa3a9a964cf51be729226584b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/510dc1c64d7b752fa3a9a964cf51be729226584b..pull/598551/head))
Merge: [`f9dcc55b83b991f4dad1ae05b35f64ea79f351de`](https://github.com/NixOS/nixpkgs/commit/f9dcc55b83b991f4dad1ae05b35f64ea79f351de)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/47771135611/attempts/1

---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase
- uradvd
- vkd3d-proton

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase
- uradvd

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase
