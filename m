From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfakefs: remove pandas from nativeCheckInputs by default, modernize
Date: Fri, 28 Aug 2026 16:40:48 +0000
Message-ID: <548434.c5455176632@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434#issuecomment-5455176632
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548434 --package python313Packages.pyfakefs --package pypy310Packages.pyfakefs.tests --package python311Packages.pyfakefs --package pypy311Packages.pyfakefs.tests --package python314Packages.pyfakefs.tests --package python3Packages.pyfakefs --package python315Packages.pyfakefs.tests --package python3Packages.pyfakefs.tests --package python314Packages.pyfakefs --package pypy311Packages.pyfakefs --package python312Packages.pyfakefs.tests --package pypy310Packages.pyfakefs --package python312Packages.pyfakefs --package python311Packages.pyfakefs.tests --package python313Packages.pyfakefs.tests --package pypy3Packages.pyfakefs.tests --package python315Packages.pyfakefs --package pypy3Packages.pyfakefs`
Commit: `39dfd99e22bdec40a2ff970de82615d4e42b1a4a`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- pypy310Packages.pyfakefs
- pypy310Packages.pyfakefs.tests.extra
- pypy3Packages.pyfakefs.tests.extra
- python311Packages.pyfakefs.tests.extra
- python315Packages.pyfakefs.tests.extra

  :white_check_mark: 9 packages built:

- pypy3Packages.pyfakefs
- python311Packages.pyfakefs
- python312Packages.pyfakefs
- python312Packages.pyfakefs.tests.extra
- python313Packages.pyfakefs
- python313Packages.pyfakefs.tests.extra
- python315Packages.pyfakefs
- python3Packages.pyfakefs
- python3Packages.pyfakefs.tests.extra
