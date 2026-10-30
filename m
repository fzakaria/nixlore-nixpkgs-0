From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: 0.2.1 -> 0.2.2
Date: Fri, 30 Oct 2026 06:08:50 +0000
Message-ID: <579559.c6516240707@nixpkgs.nixlore.dev>
In-Reply-To: <579559@nixpkgs.nixlore.dev>
References: <579559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579559#issuecomment-6516240707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579559`
Commit: [`b022ddf524587f0897d62225798aa2d483b23154`](https://github.com/NixOS/nixpkgs/commit/b022ddf524587f0897d62225798aa2d483b23154) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b022ddf524587f0897d62225798aa2d483b23154..pull/579559/head))
Merge: [`b29e4d0727a915c4d6e2f12e855021010ba77fc4`](https://github.com/NixOS/nixpkgs/commit/b29e4d0727a915c4d6e2f12e855021010ba77fc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012149501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wschw3kbdfqcqashx9hp5gfc1cc6jcwn-budslink-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fa5w1a1sq3ansr9r8y54kv5s7d46l1w-budslink-0.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- budslink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- budslink
