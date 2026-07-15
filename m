From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.availableKernelModules: add "xhci-pci-prom21" from version 7.2
Date: Wed, 15 Jul 2026 11:42:56 +0000
Message-ID: <540456.rc3586913347@nixpkgs.nixlore.dev>
In-Reply-To: <540456.patch.217f6cba0a54@nixpkgs.nixlore.dev>
References: <540456@nixpkgs.nixlore.dev> <540456.patch.217f6cba0a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540456#discussion_r3586913347
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix

This comment suggests we shouldn't be adding more things to this list.  What do you think?  If it's out of date, the comment should probably be dropped.
