From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_0: 13.0.2 -> 13.0.3
Date: Mon, 27 Apr 2026 20:48:47 +0000
Message-ID: <514134.c4330350343@nixpkgs.nixlore.dev>
In-Reply-To: <514134@nixpkgs.nixlore.dev>
References: <514134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514134#issuecomment-4330350343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514134 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_0.cudatoolkit --package cudaPackages_13_2.tests.redists-unpacked --package cudaPackages_13_0.tests.redists-installed`
Commit: `4ed0f75b073d7d6ec5a14340b5ce911e0c514cd4`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cudaPackages_13_0.cudatoolkit
- cudaPackages_13_0.tests.redists-installed
- cudaPackages_13_2.tests.redists-unpacked
