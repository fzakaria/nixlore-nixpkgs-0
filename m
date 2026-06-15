From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2-metadata-mock: 1.12.0 -> 1.13.0
Date: Mon, 15 Jun 2026 17:32:42 +0000
Message-ID: <532034.c4710570380@nixpkgs.nixlore.dev>
In-Reply-To: <532034@nixpkgs.nixlore.dev>
References: <532034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532034#issuecomment-4710570380
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532034`
Commit: [`a1437743ad033be195d83f92fd8ca29d3c92c535`](https://github.com/NixOS/nixpkgs/commit/a1437743ad033be195d83f92fd8ca29d3c92c535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1437743ad033be195d83f92fd8ca29d3c92c535..pull/532034/head))
Merge: [`53e0febc023a91438cad68bafd2d7bf842ebf8bd`](https://github.com/NixOS/nixpkgs/commit/53e0febc023a91438cad68bafd2d7bf842ebf8bd)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27563940517

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532034-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/spslv3935blh5dpz4qaq74gs73416k1f-ec2-metadata-mock-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532034-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w4qc2n1p177pbfilfn2n48adzspnyd7k-ec2-metadata-mock-1.13.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532034-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mdnkvzi4q3db2w8ncr0lh37bg99c9fi7-ec2-metadata-mock-1.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532034-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gss63ck7wx93cxffabxxda2vhkq5jwm5-ec2-metadata-mock-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ec2-metadata-mock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ec2-metadata-mock

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ec2-metadata-mock

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ec2-metadata-mock
