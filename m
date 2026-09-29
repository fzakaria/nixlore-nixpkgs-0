From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.buildRedistHook: remove fixupPropagatedBuildOutputsForMultipleOutputs fix
Date: Tue, 29 Sep 2026 16:39:13 +0000
Message-ID: <568318.c5894515110@nixpkgs.nixlore.dev>
In-Reply-To: <568318@nixpkgs.nixlore.dev>
References: <568318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568318#issuecomment-5894515110
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568318 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages.cuda_nvtx`
Commit: `65fe9eae2b57c9cb7bfbe5f352944d01b5c5be0b`

---
### `x86_64-linux`

  ✅ 1 package built:

- cudaPackages.cuda_nvtx
