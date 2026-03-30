From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: Unconditional aes_generic kernel module references
Date: Mon, 30 Mar 2026 17:46:02 +0000
Message-ID: <501777.c4156930475@nixpkgs.nixlore.dev>
In-Reply-To: <501777@nixpkgs.nixlore.dev>
References: <501777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501777#issuecomment-4156930475
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is, due to this issue the 7.0-rc kernels simply don't work with the standard LUKS setups, so IMO this issue should have priority tags added to it.
Would be resolved by #504812 or #501802
