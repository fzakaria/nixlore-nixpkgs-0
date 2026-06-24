From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sirius: remove cudaPackages.cudatoolkit
Date: Wed, 24 Jun 2026 07:53:21 +0000
Message-ID: <534828.c4787070623@nixpkgs.nixlore.dev>
In-Reply-To: <534828@nixpkgs.nixlore.dev>
References: <534828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534828#issuecomment-4787070623
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534828 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `1bbbccdf1010286958b44c02ddc80208a5db7942`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cp2k
- python313Packages.sirius
- python314Packages.sirius
- sirius
