From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation/podman: fix account-utils edge-case
Date: Thu, 10 Dec 2026 22:42:31 +0000
Message-ID: <591360.c7602945317@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360#issuecomment-7602945317
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591360 --tests --package podman`
Commit: `d0d7d43384e4d701b50bd0e2a4e8b591c6f8f5e0`

---
### `x86_64-linux`

  ✅ 7 tests built:

- podman.tests.oci-containers-podman
- podman.tests.oci-containers-podman-rootless-conmon
- podman.tests.oci-containers-podman-rootless-healthy
- podman.tests.podman-dns
- podman.tests.podman
- podman.tests.podman-tls-ghostunnel
- podman.tests.podman-with-account-utils

  ✅ 1 package built:

- podman
