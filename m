From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Thu, 12 Mar 2026 15:47:01 +0000
Message-ID: <496329.c4047837053@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4047837053
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vanilla 6.19 on nixos has been getting patches, as far as I can tell. Linux zen's default stance seems to be to wait for patches to be inherited by the upstream stable build instead of fixing things themselves. This means that if the default kernel from kernel.org has issues, nixos' default 6.19.x will probably patch it while the zen version of the same release will remain broken.

Where do you see these patches? Because I don't know where they would be.
