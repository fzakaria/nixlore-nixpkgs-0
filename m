From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: support multiple versions of cudaPackages
Date: Tue, 28 Apr 2026 09:03:34 +0000
Message-ID: <514183.c4333816591@nixpkgs.nixlore.dev>
In-Reply-To: <514183@nixpkgs.nixlore.dev>
References: <514183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514183#issuecomment-4333816591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514183 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.cuda-bindings.gpuCheck --package python3Packages.cuda-bindings.gpuCheck`
Commit: `e1b579ca9fba8456090bffca6590129fea2b4aef`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.cuda-bindings.gpuCheck
- python314Packages.cuda-bindings.gpuCheck.dist (python314Packages.cuda-bindings.gpuCheck.dist.dist)
- python3Packages.cuda-bindings.gpuCheck
- python3Packages.cuda-bindings.gpuCheck.dist (python3Packages.cuda-bindings.gpuCheck.dist.dist)
