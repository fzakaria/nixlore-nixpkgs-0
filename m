From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.manubulon-snmp-plugins: 2.1.0-unstable-2024-03-13 -> 0-unstable-2024-03-13
Date: Sat, 31 Oct 2026 05:29:47 +0000
Message-ID: <516797.c6539576234@nixpkgs.nixlore.dev>
In-Reply-To: <516797@nixpkgs.nixlore.dev>
References: <516797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516797#issuecomment-6539576234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 516797 --eval local`
Commit: [`f2ece72365112067f91206f7cab625e9f652bda1`](https://github.com/NixOS/nixpkgs/commit/f2ece72365112067f91206f7cab625e9f652bda1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2ece72365112067f91206f7cab625e9f652bda1..pull/516797/head))
Merge: [`7bb0d275c0ed65878fa044b7774d72b2f65ac937`](https://github.com/NixOS/nixpkgs/commit/7bb0d275c0ed65878fa044b7774d72b2f65ac937)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41171244342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1xlsb839lfyrlbi8l0s1p08m4vrh8mi-manubulon-snmp-plugins-0-unstable-2024-03-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2nah5p61qfisyz65k7ffdaa2v546yh35-manubulon-snmp-plugins-0-unstable-2024-03-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b58qql8lbkf21142pnhfwrc15if7nd5q-manubulon-snmp-plugins-0-unstable-2024-03-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nagiosPlugins.manubulon-snmp-plugins

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nagiosPlugins.manubulon-snmp-plugins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nagiosPlugins.manubulon-snmp-plugins
