From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_3: init at 13.3.0
Date: Mon, 01 Jun 2026 12:26:31 +0000
Message-ID: <525130.c4592553099@nixpkgs.nixlore.dev>
In-Reply-To: <525130@nixpkgs.nixlore.dev>
References: <525130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525130#issuecomment-4592553099
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525130 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_3.cudatoolkit --package cudaPackages_13_3.tests.redists-installed --package cudaPackages_13_3.tests.redists-unpacked`
Commit: `fe55e1a3787ab10fa79b35f0ac35a8df821965b7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cudaPackages_13_3.tests.redists-installed
- cudaPackages_13_3.tests.redists-unpacked
