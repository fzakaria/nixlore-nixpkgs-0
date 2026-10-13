From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuco: init at 0-unstable-2026-07-02
Date: Tue, 13 Oct 2026 04:00:42 +0000
Message-ID: <573480.c6137934329@nixpkgs.nixlore.dev>
In-Reply-To: <573480@nixpkgs.nixlore.dev>
References: <573480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573480#issuecomment-6137934329
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573480 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package cudaPackages.cuco.gpuCheck --package cudaPackages.cuco`
Commit: `95c3829de0c0f68c98a1de0b69db73deee6a6df7`

---
### `x86_64-linux`

  ✅ 2 packages built:

- cudaPackages.cuco
- cudaPackages.cuco.gpuCheck
