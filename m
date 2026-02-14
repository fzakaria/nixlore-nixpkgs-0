From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_1: init at 13.1.1
Date: Sat, 14 Feb 2026 16:07:27 +0000
Message-ID: <486717.c3902108496@nixpkgs.nixlore.dev>
In-Reply-To: <486717@nixpkgs.nixlore.dev>
References: <486717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486717#issuecomment-3902108496
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486717 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_1.tests.redists-unpacked --package cudaPackages_13_1.tests.redists-installed --package cudaPackages_13_1.cudatoolkit`
Commit: `4766a37f41cb90c845a62bc3b97be2eafa786e1c`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cudaPackages_13_1.cudatoolkit
- cudaPackages_13_1.tests.redists-installed
- cudaPackages_13_1.tests.redists-unpacked

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- cudaPackages_13_1.cudatoolkit
- cudaPackages_13_1.tests.redists-installed
- cudaPackages_13_1.tests.redists-unpacked
