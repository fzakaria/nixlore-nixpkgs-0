From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umpire: remove cudatoolkit, enable strictDeps, __structuredAttrs
Date: Sun, 28 Jun 2026 05:39:27 +0000
Message-ID: <536196.c4825002364@nixpkgs.nixlore.dev>
In-Reply-To: <536196@nixpkgs.nixlore.dev>
References: <536196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536196#issuecomment-4825002364
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536196 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `7ca61e88ac477416efe9ccdaf511a1e2e08fa896`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cp2k
- python313Packages.sirius
- python314Packages.sirius
- sirius
- umpire
