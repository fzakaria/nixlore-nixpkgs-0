From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executorch: fix cuda build
Date: Tue, 28 Apr 2026 14:31:49 +0000
Message-ID: <514420.c4336224227@nixpkgs.nixlore.dev>
In-Reply-To: <514420@nixpkgs.nixlore.dev>
References: <514420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514420#issuecomment-4336224227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514420 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `68d9bb07509dc44b9dddf51302f76d2077572013`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- python313Packages.executorch
- python313Packages.executorch.dist
