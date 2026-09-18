From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Fri, 18 Sep 2026 13:32:41 +0000
Message-ID: <560567.c5730735942@nixpkgs.nixlore.dev>
In-Reply-To: <560567@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#issuecomment-5730735942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560567 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.numba-cuda.gpuCheck --package python313Packages.numba-cuda.gpuCheck`
Commit: `7b63331da295006de7540511ba90c681baadc87d`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.numba-cuda.gpuCheck
- python313Packages.numba-cuda.gpuCheck
