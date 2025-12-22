From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.llvm-vs-code-extensions.lldb-dap: 0.2.18 -> 0.4.1
Date: Mon, 22 Dec 2025 21:59:08 +0000
Message-ID: <472354.c3684312729@nixpkgs.nixlore.dev>
In-Reply-To: <472354@nixpkgs.nixlore.dev>
References: <472354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472354#issuecomment-3684312729
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472354`
Commit: [`2a2f6224493d8f017bd89a79b6816f5081f17ef3`](https://github.com/NixOS/nixpkgs/commit/2a2f6224493d8f017bd89a79b6816f5081f17ef3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a2f6224493d8f017bd89a79b6816f5081f17ef3..pull/472354/head))
Merge: [`eb85d6d2a109be28c5aaf2ca206b464575cabe86`](https://github.com/NixOS/nixpkgs/commit/eb85d6d2a109be28c5aaf2ca206b464575cabe86)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444937218

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472354-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xnjjlyw48sad5n6mzwyw7gcjchpnkcs0-vscode-extension-llvm-vs-code-extensions-lldb-dap-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472354-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vacjyhvq5dlhzkrpsqcblxp08mi6qwv5-vscode-extension-llvm-vs-code-extensions-lldb-dap-0.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472354-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rrmxk01lv2sxjfi5r710lir0fnaah676-vscode-extension-llvm-vs-code-extensions-lldb-dap-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472354-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m98nnxmyaal3cmq42ky5zgy2v0r3xhyr-vscode-extension-llvm-vs-code-extensions-lldb-dap-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.llvm-vs-code-extensions.lldb-dap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.llvm-vs-code-extensions.lldb-dap

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.llvm-vs-code-extensions.lldb-dap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.llvm-vs-code-extensions.lldb-dap
