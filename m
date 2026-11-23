From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spfft/sirius/cp2k: fix rocm build support
Date: Mon, 23 Nov 2026 14:59:57 +0000
Message-ID: <592129.c7104865767@nixpkgs.nixlore.dev>
In-Reply-To: <592129@nixpkgs.nixlore.dev>
References: <592129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592129#issuecomment-7104865767
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592129 --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package openfoam --skip-package-regex python313*`
Commit: `0e0562ff71e0142af5b4f03257f8d9ba2739d481`

---
### `x86_64-linux`

  ✅ 3 packages built:

- spfft
- sirius
- cp2k
