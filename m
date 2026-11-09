From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware.nix: remove the `sata_inic162x` module from initrd
Date: Mon, 09 Nov 2026 09:31:55 +0000
Message-ID: <585192.c6736724113@nixpkgs.nixlore.dev>
In-Reply-To: <585192@nixpkgs.nixlore.dev>
References: <585192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585192#issuecomment-6736724113
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to kill it from the default kconfig too, if it auto-probes anything...
