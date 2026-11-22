From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush-lyrics: 7.5.1 -> 7.5.2
Date: Sun, 22 Nov 2026 08:09:06 +0000
Message-ID: <591610.c7076340145@nixpkgs.nixlore.dev>
In-Reply-To: <591610@nixpkgs.nixlore.dev>
References: <591610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591610#issuecomment-7076340145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591610`
Commit: [`17711b43ed4e89fdd35acb69c0086444f72fecd7`](https://github.com/NixOS/nixpkgs/commit/17711b43ed4e89fdd35acb69c0086444f72fecd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17711b43ed4e89fdd35acb69c0086444f72fecd7..pull/591610/head))
Merge: [`1d55f1e6114249b1327ab44a2eb47dd40de594bb`](https://github.com/NixOS/nixpkgs/commit/1d55f1e6114249b1327ab44a2eb47dd40de594bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000346547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxlb2ra91h7lwy98qb5mfkq2if965q3h-rush-lyrics-7.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28a9b1xawjmik7ifjdd1294n723fjn78-rush-lyrics-7.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rush-lyrics

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rush-lyrics
