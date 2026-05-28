From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_2: 13.2.0 -> 13.2.1
Date: Thu, 28 May 2026 10:26:52 +0000
Message-ID: <525132.c4563108268@nixpkgs.nixlore.dev>
In-Reply-To: <525132@nixpkgs.nixlore.dev>
References: <525132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525132#issuecomment-4563108268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525132 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_2.tests.redists-installed --package cudaPackages_13_2.tests.redists-unpacked --package cudaPackages_13_2.cudatoolkit`
Commit: `d5bbc589f27e05d65e443bf1ff22f80777dd81e1`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cudaPackages_13_2.cudatoolkit
- cudaPackages_13_2.tests.redists-installed
- cudaPackages_13_2.tests.redists-unpacked
