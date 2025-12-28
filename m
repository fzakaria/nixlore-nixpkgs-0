From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.js-debug: init at 1.105.0
Date: Sun, 28 Dec 2025 19:40:58 +0000
Message-ID: <472736.c3694992640@nixpkgs.nixlore.dev>
In-Reply-To: <472736@nixpkgs.nixlore.dev>
References: <472736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472736#issuecomment-3694992640
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472736`
Commit: [`28b6037b96ac11a3334c610204f6338c8f57a200`](https://github.com/NixOS/nixpkgs/commit/28b6037b96ac11a3334c610204f6338c8f57a200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28b6037b96ac11a3334c610204f6338c8f57a200..pull/472736/head))
Merge: [`dd48c2306c4d39c19b3ded706a6425c2ac4d2c4c`](https://github.com/NixOS/nixpkgs/commit/dd48c2306c4d39c19b3ded706a6425c2ac4d2c4c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20558574944

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472736-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nlm5r6acnjsvxxmv7l34cpkphq6v2qsf-vscode-extension-vscode-js-debug-1.105.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472736-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rg5wdf85yr9fj8wgykmz6dgvr8v9ix1n-vscode-extension-vscode-js-debug-1.105.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472736-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1ngr67r3za3vila1hij6gz7hxajplnz1-vscode-extension-vscode-js-debug-1.105.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472736-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/68yy0i3ws1zsjp5vdgkkihr1daxwk03c-vscode-extension-vscode-js-debug-1.105.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.js-debug

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.js-debug

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.js-debug

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.js-debug
