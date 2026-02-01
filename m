From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sun, 01 Feb 2026 15:04:13 +0000
Message-ID: <434122.c3831170353@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#issuecomment-3831170353
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix works for me, I*m finally able to boot my RISCV image with btrfs rootfs in QEMU

https://github.com/user-attachments/assets/9818b0ac-118c-4f8c-ab69-e2ca85edfef6
