From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spedread: 2.8.1 -> 2.8.2
Date: Thu, 12 Nov 2026 15:15:05 +0000
Message-ID: <586991.c6827531167@nixpkgs.nixlore.dev>
In-Reply-To: <586991@nixpkgs.nixlore.dev>
References: <586991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586991#issuecomment-6827531167
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586991`
Commit: [`0203123556615937b6ed57838f1546e24bd66bd1`](https://github.com/NixOS/nixpkgs/commit/0203123556615937b6ed57838f1546e24bd66bd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0203123556615937b6ed57838f1546e24bd66bd1..pull/586991/head))
Merge: [`4d05bdac959ac41673e3c9e50a58a609881ea8b7`](https://github.com/NixOS/nixpkgs/commit/4d05bdac959ac41673e3c9e50a58a609881ea8b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43245339545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d13nplqhi9jnn12j7511dqcpbwbzk5dq-spedread-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g81c7fa3zijhga5nncppllfvshb21p0c-spedread-2.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spedread

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spedread
