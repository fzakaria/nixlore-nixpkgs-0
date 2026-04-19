From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsenum: 1.2.4.2 -> 1.3.2
Date: Sun, 19 Apr 2026 19:36:47 +0000
Message-ID: <511526.c4276662856@nixpkgs.nixlore.dev>
In-Reply-To: <511526@nixpkgs.nixlore.dev>
References: <511526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511526#issuecomment-4276662856
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511526`
Commit: [`abc5fc226060dad2a081ed7da3bef744e6a722ac`](https://github.com/NixOS/nixpkgs/commit/abc5fc226060dad2a081ed7da3bef744e6a722ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abc5fc226060dad2a081ed7da3bef744e6a722ac..pull/511526/head))
Merge: [`241a162cb51089b249cdd91d78aefcc4acd17f61`](https://github.com/NixOS/nixpkgs/commit/241a162cb51089b249cdd91d78aefcc4acd17f61)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24637294918

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511526-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8lfhddkbn6h79aignn6s4skibcg6bphd-dnsenum-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511526-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6xm945xwzvhsw4vr5jxnf7wcxpwwhm0l-dnsenum-1.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511526-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6vllyqk7x9b8il5720bw2b45xlmrgma2-dnsenum-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511526-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/q4j1v7s91wwfn528hcwqm45x3l3zjc5b-dnsenum-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dnsenum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dnsenum

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dnsenum

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dnsenum
