From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpledbus: 1.3.0 -> 1.4.0
Date: Mon, 09 Nov 2026 09:05:45 +0000
Message-ID: <585100.c6736235098@nixpkgs.nixlore.dev>
In-Reply-To: <585100@nixpkgs.nixlore.dev>
References: <585100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585100#issuecomment-6736235098
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585100`
Commit: [`82220d33bbfb2fd0457f124dc4e123763100333a`](https://github.com/NixOS/nixpkgs/commit/82220d33bbfb2fd0457f124dc4e123763100333a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82220d33bbfb2fd0457f124dc4e123763100333a..pull/585100/head))
Merge: [`a6a74e0738bc3b0a83cc206c8d79500825e3a023`](https://github.com/NixOS/nixpkgs/commit/a6a74e0738bc3b0a83cc206c8d79500825e3a023)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/42590364756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/cm7fk009s29g4s8gqy1rd7473075qwpg-zmkbatx-1.0.1 \
  /nix/store/qfbr4r2ylvh1vx35jjaz5w04pb23m98w-simpledbus-1.4.0 \
  /nix/store/dcjfzjv59661d8jfhdnys0wqwvlypdsx-simpledbus-1.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/lxkp62a5z6n4f0phif0pqhyybplp9npv-zmkbatx-1.0.1 \
  /nix/store/0wjhvia08lja589x1ry1jhbgn0wanghy-simpledbus-1.4.0-dev \
  /nix/store/pjyyg6flb0q7y7sc6i4rk1i8d3gnlgdk-simpledbus-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx
