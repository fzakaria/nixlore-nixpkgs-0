From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: 0.10.4 -> 0.10.7
Date: Tue, 12 May 2026 12:29:48 +0000
Message-ID: <519303.r4272241106@nixpkgs.nixlore.dev>
In-Reply-To: <519303@nixpkgs.nixlore.dev>
References: <519303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519303#pullrequestreview-4272241106
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, #476372 works! I double-checked that v1.20.0 of the VS Code extension was released together with v0.10.7 of the language server.

I tested this on a Wasm file in VS Code and it looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519303`
Commit: `1b3291df7eb62ce5a0f579018396c8355f92dc7e`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- vscode-extensions.gplane.wasm-language-tools
- wasm-language-tools

Reviewed-by: samestep <samestep@users.noreply.github.com>
