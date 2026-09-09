From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensplat: replace `cudatoolkit` with `cuda_nvcc`
Date: Wed, 09 Sep 2026 20:54:02 +0000
Message-ID: <561412.c5608601109@nixpkgs.nixlore.dev>
In-Reply-To: <561412@nixpkgs.nixlore.dev>
References: <561412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561412#issuecomment-5608601109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561412 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `1821f7652abd4a34fda693c9ed0e3818f78113a7`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- opensplatWithRocm

  :white_check_mark: 1 package built:

- opensplat (opensplatWithCuda)
