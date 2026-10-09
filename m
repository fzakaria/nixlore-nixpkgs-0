From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finufft: devendor cpm-cmake
Date: Fri, 09 Oct 2026 02:02:29 +0000
Message-ID: <571943.c6072737634@nixpkgs.nixlore.dev>
In-Reply-To: <571943@nixpkgs.nixlore.dev>
References: <571943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571943#issuecomment-6072737634
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571943 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --additional-package finufft.gpuCheck`
Commit: `bf5a2c94b8c78e80e7744eed6bda08e025345472`

---
### `x86_64-linux`

  ✅ 5 packages built:

- cpm-cmake
- finufft
- finufft.gpuCheck
- python314Packages.finufft
- python313Packages.finufft
