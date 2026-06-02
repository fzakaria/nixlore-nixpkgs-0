From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cudaPackages_13_3: init at 13.3.0
Date: Tue, 02 Jun 2026 09:32:57 +0000
Message-ID: <527055.c4601051696@nixpkgs.nixlore.dev>
In-Reply-To: <527055@nixpkgs.nixlore.dev>
References: <527055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527055#issuecomment-4601051696
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527055 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13_3.tests.redists-installed --package cudaPackages_13_3.tests.redists-unpacked --package cudaPackages_13_3.cudatoolkit`
Commit: `b48bc864539bfac9d8ef775d38373a4f2ba6c371`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages_13_3.tests.redists-installed
- cudaPackages_13_3.tests.redists-unpacked

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages_13_3.tests.redists-installed
- cudaPackages_13_3.tests.redists-unpacked

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cudaPackages_13_3.tests.redists-unpacked

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cudaPackages_13_3.tests.redists-unpacked
