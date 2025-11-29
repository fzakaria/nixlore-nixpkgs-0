From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: remove unused dependency from httpcore
Date: Sat, 29 Nov 2025 22:08:57 +0000
Message-ID: <466339.c3591980246@nixpkgs.nixlore.dev>
In-Reply-To: <466339@nixpkgs.nixlore.dev>
References: <466339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466339#issuecomment-3591980246
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466339`
Commit: [`ea34eac61bf8d9463b03d74bd9559f9f3d759972`](https://github.com/NixOS/nixpkgs/commit/ea34eac61bf8d9463b03d74bd9559f9f3d759972) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea34eac61bf8d9463b03d74bd9559f9f3d759972..pull/466339/head))
Merge: [`7dabe7f314104f220ceef563c6ac6cc242a10f0b`](https://github.com/NixOS/nixpkgs/commit/7dabe7f314104f220ceef563c6ac6cc242a10f0b)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/19787851750

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.doc
- qemu_full.ga

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
