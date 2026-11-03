From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olvid: 3.1.1 -> 3.3.0
Date: Tue, 03 Nov 2026 07:15:00 +0000
Message-ID: <564796.c6597725892@nixpkgs.nixlore.dev>
In-Reply-To: <564796@nixpkgs.nixlore.dev>
References: <564796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564796#issuecomment-6597725892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 564796`
Commit: [`2802dfbb6c830482aff115da2bb8aa5835eff173`](https://github.com/NixOS/nixpkgs/commit/2802dfbb6c830482aff115da2bb8aa5835eff173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2802dfbb6c830482aff115da2bb8aa5835eff173..pull/564796/head))
Merge: [`3cf1c503e3f745a1151b6cc28f78b121e764e1b4`](https://github.com/NixOS/nixpkgs/commit/3cf1c503e3f745a1151b6cc28f78b121e764e1b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41594783866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gn63sz9n2n6nwq6brdr212hcnnk5czn-olvid-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r97656x2s2d5822r51qdjk481n3andxh-olvid-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- olvid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olvid
