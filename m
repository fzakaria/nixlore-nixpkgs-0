From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: build for `cudaCapabilities`
Date: Tue, 24 Nov 2026 04:17:03 +0000
Message-ID: <589194.c7121876883@nixpkgs.nixlore.dev>
In-Reply-To: <589194@nixpkgs.nixlore.dev>
References: <589194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589194#issuecomment-7121876883
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589194 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `abae083d0d34ebc8f53e2497aa9f29db0e202bcb`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- opensplatWithRocm

  ✅ 1 package built:

- opensplat (opensplatWithCuda)
