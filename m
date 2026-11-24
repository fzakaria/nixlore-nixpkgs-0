From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-10-27 -> 3.7.0-unstable-2026-11-20
Date: Tue, 24 Nov 2026 23:50:01 +0000
Message-ID: <584983.c7147845528@nixpkgs.nixlore.dev>
In-Reply-To: <584983@nixpkgs.nixlore.dev>
References: <584983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584983#issuecomment-7147845528
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 584983`
Commit: [`239c47d20578555efc3103219886a171e2b0f43c`](https://github.com/NixOS/nixpkgs/commit/239c47d20578555efc3103219886a171e2b0f43c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/239c47d20578555efc3103219886a171e2b0f43c..pull/584983/head))
Merge: [`d2087c6f4f0c51d996c46bffb8ebfc1845067356`](https://github.com/NixOS/nixpkgs/commit/d2087c6f4f0c51d996c46bffb8ebfc1845067356)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45510201968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0dqan3akqy2b6g3dka2xry7m39cvpj1-musescore-evolution-3.7.0-unstable-2026-11-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ba8x165w3f6qgqj6z2jyvij6cgi6spip-musescore-evolution-3.7.0-unstable-2026-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musescore-evolution

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musescore-evolution
