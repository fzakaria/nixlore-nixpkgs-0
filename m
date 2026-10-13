From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-core: fix gpuCheck
Date: Tue, 13 Oct 2026 12:04:06 +0000
Message-ID: <573466.c6145118444@nixpkgs.nixlore.dev>
In-Reply-To: <573466@nixpkgs.nixlore.dev>
References: <573466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573466#issuecomment-6145118444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573466 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.cuda-core.gpuCheck --package python314Packages.cuda-core.gpuCheck`
Commit: `809eea01c7520ba48dca4268a769afec050383f1`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.cuda-core.gpuCheck
- python314Packages.cuda-core.gpuCheck
