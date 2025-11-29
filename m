From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ceph: remove unused dependency from httpcore
Date: Sat, 29 Nov 2025 23:36:48 +0000
Message-ID: <466357.c3592025365@nixpkgs.nixlore.dev>
In-Reply-To: <466357@nixpkgs.nixlore.dev>
References: <466357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466357#issuecomment-3592025365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466357 --additional-package ceph.passthru.tests`
Commit: `71a31902735211f53e939799c348f9f3991daf51`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- ceph.passthru.tests.ceph-multi-node
- ceph.passthru.tests.ceph-single-node
- ceph.passthru.tests.ceph-single-node-bluestore
- ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
