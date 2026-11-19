From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: clean up channel blockers and add reasons
Date: Thu, 19 Nov 2026 15:14:41 +0000
Message-ID: <588573.c7013225582@nixpkgs.nixlore.dev>
In-Reply-To: <588573@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573#issuecomment-7013225582
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally care more for `nixos-unstable` and `nixos-YY.MM`

This PR cleaned (some of) those packages from blocking the NixOS channels as well.

I do find it hard to choose a big set of packages to block on, though.
