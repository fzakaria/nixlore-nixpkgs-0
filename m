From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable DMABUF_MOVE_NOTIFY and HSA_AMD_P2P
Date: Mon, 29 Sep 2025 13:21:23 +0000
Message-ID: <447016.c3346920842@nixpkgs.nixlore.dev>
In-Reply-To: <447016@nixpkgs.nixlore.dev>
References: <447016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447016#issuecomment-3346920842
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Debian](https://lists.debian.org/debian-kernel/2024/12/msg00167.html) and [ubuntu](https://bugs.launchpad.net/ubuntu/+source/linux-oem-6.0/+bug/1987394) do.

Looks to me like fedora does?

https://gitlab.com/cki-project/kernel-ark/-/blob/os-build/redhat/configs/rhel/generic/CONFIG_HSA_AMD_P2P
