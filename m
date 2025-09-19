From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add sharedDirectories.<name>.readOnly option
Date: Fri, 19 Sep 2025 04:33:41 +0000
Message-ID: <444210.c3310519713@nixpkgs.nixlore.dev>
In-Reply-To: <444210@nixpkgs.nixlore.dev>
References: <444210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444210#issuecomment-3310519713
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re qemu-vm-external-disk-image on aarch64: Not exactly sure if the "no space left on device" has been introduced by my PR; I suppose I'll check if it fails without my changes
Even weirder that it doesn't fail on x86_64
