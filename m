From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.clipboard:_0-unstable-2026-09-25_?= =?utf-8?q?=E2=86=92_0-unstable-2026-10-13?=
Date: Tue, 13 Oct 2026 16:57:14 +0000
Message-ID: <573656.c6150752259@nixpkgs.nixlore.dev>
In-Reply-To: <573656@nixpkgs.nixlore.dev>
References: <573656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573656#issuecomment-6150752259
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573656`
Commit: [`8524ecfd978fb1507af97a32c45d3f8047c3e334`](https://github.com/NixOS/nixpkgs/commit/8524ecfd978fb1507af97a32c45d3f8047c3e334) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8524ecfd978fb1507af97a32c45d3f8047c3e334..pull/573656/head))
Merge: [`ad31500fde0d9c708508aec573ede508380c6bbf`](https://github.com/NixOS/nixpkgs/commit/ad31500fde0d9c708508aec573ede508380c6bbf)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/38434075453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fjzcj9nq3qhdw0wp51yhicacqdkk3nlj-clipboard.yazi-0-unstable-2026-10-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qbipw0ghrlankbma3pb4pimrigr483g6-clipboard.yazi-0-unstable-2026-10-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jwmjn5br3fagy6b3fcrkjxs2bfr8fsdn-clipboard.yazi-0-unstable-2026-10-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard
