From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-videobridge: 2.3-318-gbf271b11f -> 2.3-358-gf8efaa72c
Date: Wed, 18 Nov 2026 18:25:03 +0000
Message-ID: <589858.c6987666106@nixpkgs.nixlore.dev>
In-Reply-To: <589858@nixpkgs.nixlore.dev>
References: <589858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589858#issuecomment-6987666106
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589858`
Commit: [`1084b2f5d8d777150bd34138e2bf9a557df5d359`](https://github.com/NixOS/nixpkgs/commit/1084b2f5d8d777150bd34138e2bf9a557df5d359) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1084b2f5d8d777150bd34138e2bf9a557df5d359..pull/589858/head))
Merge: [`795be2178849cef8051153178318cb2d6ef32040`](https://github.com/NixOS/nixpkgs/commit/795be2178849cef8051153178318cb2d6ef32040)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44369072570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v09zydm73vlhbiagyzn527dpjfxz7qv-jitsi-videobridge2-2.3-358-gf8efaa72c
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08dg0xh9ccpdcjvp29z1c4x4isyzklmr-jitsi-videobridge2-2.3-358-gf8efaa72c
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jitsi-videobridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jitsi-videobridge
