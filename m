From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_2: init at 13.2.0
Date: Tue, 10 Mar 2026 17:06:19 +0000
Message-ID: <498523.c4033049026@nixpkgs.nixlore.dev>
In-Reply-To: <498523@nixpkgs.nixlore.dev>
References: <498523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498523#issuecomment-4033049026
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498523 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_2.cudatoolkit --package cudaPackages_13_2.tests.redists-unpacked --package cudaPackages_13_2.tests.redists-installed`
Commit: `cfa1f3da48ac9533e0114e90f20c0219612672a7`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cudaPackages_13_2.cudatoolkit
- cudaPackages_13_2.tests.redists-installed
- cudaPackages_13_2.tests.redists-unpacked
