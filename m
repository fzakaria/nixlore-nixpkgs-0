From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton11-12 -> GE-Proton11-14
Date: Thu, 26 Nov 2026 01:32:07 +0000
Message-ID: <593147.c7179868222@nixpkgs.nixlore.dev>
In-Reply-To: <593147@nixpkgs.nixlore.dev>
References: <593147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593147#issuecomment-7179868222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593147`
Commit: [`780f28337054a04ce88e2486efe87dd1abbd4aad`](https://github.com/NixOS/nixpkgs/commit/780f28337054a04ce88e2486efe87dd1abbd4aad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/780f28337054a04ce88e2486efe87dd1abbd4aad..pull/593147/head))
Merge: [`ea7a5e9b202e800eddd5f6350e382153fe1cdd5d`](https://github.com/NixOS/nixpkgs/commit/ea7a5e9b202e800eddd5f6350e382153fe1cdd5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736093443/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chf53rzdvxhkyqwzrmlck7mildm6dhyr-proton-ge-bin-GE-Proton11-14-steamcompattool \
  /nix/store/1zvspiayq6s5s5mqz23v6d0wj431c114-proton-ge-bin-GE-Proton11-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjsc528nzvgr86c1rykjyx4plkfd2y75-proton-ge-bin-GE-Proton11-14 \
  /nix/store/6rhf1dzlyl54pvnh85q9100vi99j3lgc-proton-ge-bin-GE-Proton11-14-steamcompattool
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-ge-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proton-ge-bin
