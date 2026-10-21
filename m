From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: build with cython_3_2
Date: Wed, 21 Oct 2026 22:35:03 +0000
Message-ID: <577065.c6328053214@nixpkgs.nixlore.dev>
In-Reply-To: <577065@nixpkgs.nixlore.dev>
References: <577065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577065#issuecomment-6328053214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577065 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.cuda-bindings --package python3Packages.cuda-bindings.gpuCheck`
Commit: `998f9aada0a2ad5723c6d29c166009226c76603c`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python3Packages.cuda-bindings
- python3Packages.cuda-bindings.gpuCheck
