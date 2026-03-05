From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: does not generate working config for LVM raid setup and LUKS-on-LVM
Date: Thu, 05 Mar 2026 18:17:38 +0000
Message-ID: <432258.c4006827111@nixpkgs.nixlore.dev>
In-Reply-To: <432258@nixpkgs.nixlore.dev>
References: <432258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432258#issuecomment-4006827111
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I will close this, as with `boot.initrd.systemd.enable = true` this works just fine
