From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 21:02:18 +0000
Message-ID: <516228.c4374459466@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374459466
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, the Flake I'm currently using does not touch the derivation itself in a way that should affect things towards what I experience.

This is probably the file in interest: https://github.com/xddxdd/nix-cachyos-kernel/blob/1c4780239e9fa3d8140be94303fdc907973945d4/zfs-cachyos/default.nix
