From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.netatop: install module through modules_install
Date: Tue, 20 Oct 2026 08:33:54 +0000
Message-ID: <576283.c6286890471@nixpkgs.nixlore.dev>
In-Reply-To: <576283@nixpkgs.nixlore.dev>
References: <576283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576283#issuecomment-6286890471
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 576283`
Commit: [`078feed6bef2bde1e42682e0ad838fbb8854a77d`](https://github.com/NixOS/nixpkgs/commit/078feed6bef2bde1e42682e0ad838fbb8854a77d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/078feed6bef2bde1e42682e0ad838fbb8854a77d..pull/576283/head))
Merge: [`91888c9fc56196b245df3caec782cfd6c683095e`](https://github.com/NixOS/nixpkgs/commit/91888c9fc56196b245df3caec782cfd6c683095e)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/39393508695/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_1.netatop
- linuxKernel.packages.linux_6_12.netatop
- linuxPackages.netatop (linuxKernel.packages.linux_6_18.netatop)
- linuxKernel.packages.linux_6_6.netatop
- linuxKernel.packages.linux_7_2.netatop
- linuxPackages_latest.netatop (linuxKernel.packages.linux_7_3.netatop)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod_latest.netatop (linuxKernel.packages.linux_xanmod_latest.netatop, linuxPackages_xanmod_stable.netatop)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_1.netatop
- linuxKernel.packages.linux_6_12.netatop
- linuxPackages.netatop (linuxKernel.packages.linux_6_18.netatop)
- linuxKernel.packages.linux_6_6.netatop
- linuxKernel.packages.linux_7_2.netatop
- linuxPackages_latest.netatop (linuxKernel.packages.linux_7_3.netatop)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
