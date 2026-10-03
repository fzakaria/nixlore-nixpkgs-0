From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx and rocmPackages.rocProfiler: respect localGpuTargets
Date: Sat, 03 Oct 2026 11:55:21 +0000
Message-ID: <569774.c5968913265@nixpkgs.nixlore.dev>
In-Reply-To: <569774@nixpkgs.nixlore.dev>
References: <569774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569774#issuecomment-5968913265
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` when building with `clr.localGpuTargets` set.

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package pkgs.pkgsRocm.rocmPackages.migraphx --package pkgs.pkgsRocm.rocmPackages.rocprofiler`

---
### `x86_64-linux`

  ✅ 2 packages built:

- pkgs.pkgsRocm.rocmPackages.migraphx
- pkgs.pkgsRocm.rocmPackages.rocprofiler

cc @NixOS/rocm
