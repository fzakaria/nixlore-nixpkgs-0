From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 07:02:08 +0000
Message-ID: <593453.c7185027812@nixpkgs.nixlore.dev>
In-Reply-To: <593453@nixpkgs.nixlore.dev>
References: <593453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593453#issuecomment-7185027812
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593453`
Commit: [`dafdde4ac7c62a7a563e36b5e77a76743b047df0`](https://github.com/NixOS/nixpkgs/commit/dafdde4ac7c62a7a563e36b5e77a76743b047df0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dafdde4ac7c62a7a563e36b5e77a76743b047df0..pull/593453/head))
Merge: [`f50ad73066f4efb0192fa07a01fb5d0aedd0133f`](https://github.com/NixOS/nixpkgs/commit/f50ad73066f4efb0192fa07a01fb5d0aedd0133f)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/45771409096/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/njswsvqy4v4lyzwqqawcsbrjfwpn5mii-freerouting-2.6.0
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- freerouting
