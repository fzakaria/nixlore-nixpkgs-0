From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton.gpuCheck: skip flaky tests
Date: Wed, 11 Feb 2026 12:21:47 +0000
Message-ID: <489387.c3884085933@nixpkgs.nixlore.dev>
In-Reply-To: <489387@nixpkgs.nixlore.dev>
References: <489387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489387#issuecomment-3884085933
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489387 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.triton.gpuCheck --package python314Packages.triton.gpuCheck`
Commit: `274e73a888b1bdb10deb52edb72e22b93ddb9396`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.triton.gpuCheck
- python314Packages.triton.gpuCheck
