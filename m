From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Fri, 12 Sep 2025 11:08:43 +0000
Message-ID: <425700.c3284840558@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3284840558
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change looks like a reasonable improvement.

I was using these references to build reports such as https://reproducibility.nixos.social/reports/nixos-minimal-25.05pre784457.9115088d5334-x86_64-linux.iso . Would you happen to have any recommendation on how to get the tree of references to things that make it into the ISO now?
