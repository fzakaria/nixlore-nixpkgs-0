From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: remove unused fuse
Date: Mon, 20 Jul 2026 12:35:34 +0000
Message-ID: <543809.c5022285832@nixpkgs.nixlore.dev>
In-Reply-To: <543809@nixpkgs.nixlore.dev>
References: <543809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543809#issuecomment-5022285832
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 543809`
Commit: [`7f9d0310c08c549c750f16994e8221df3b81981a`](https://github.com/NixOS/nixpkgs/commit/7f9d0310c08c549c750f16994e8221df3b81981a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f9d0310c08c549c750f16994e8221df3b81981a..pull/543809/head))
Merge: [`c7b5baf134ac8339399dfcec8983e9681502387f`](https://github.com/NixOS/nixpkgs/commit/c7b5baf134ac8339399dfcec8983e9681502387f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/29737057503/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- qemu_full
- sambaFull (samba4Full)

  :white_check_mark: 12 packages built:

- fio
- kdiskmark
- libnbd
- nbdkit
- ocamlPackages.nbd
- ocamlPackages_latest.nbd
- poke
- python313Packages.libnbd
- python314Packages.libnbd
- virt-v2v
- virtnbdbackup
- xfstests

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- qemu_full

  :white_check_mark: 11 packages built:

- fio
- kdiskmark
- libnbd
- nbdkit
- ocamlPackages.nbd
- ocamlPackages_latest.nbd
- poke
- python313Packages.libnbd
- python314Packages.libnbd
- virtnbdbackup
- xfstests
