From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualization: virtualisation.useEFIBoot and virtualisation.qemu do not exist
Date: Sat, 27 Jun 2026 14:10:16 +0000
Message-ID: <536051.c4818295970@nixpkgs.nixlore.dev>
In-Reply-To: <536051@nixpkgs.nixlore.dev>
References: <536051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536051#issuecomment-4818295970
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the QEMU and OVMF maintainers from this as they are not the correct individuals to ping. This sounds like at best a libvirt problem.

If options don't exist, I suspect you're holding it wrong, not that this is a bug. I know nothing about libvirt or virt-manager.
