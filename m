From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Fri, 18 Sep 2026 21:10:15 +0000
Message-ID: <560567.c5736226226@nixpkgs.nixlore.dev>
In-Reply-To: <560567@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#issuecomment-5736226226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560567 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.numba-cuda.gpuCheck --package python314Packages.numba-cuda.gpuCheck`
Commit: `6fe9a6eefb4e908c402b3a2bd27d01e99e7234b5`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.numba-cuda.gpuCheck
- python314Packages.numba-cuda.gpuCheck
