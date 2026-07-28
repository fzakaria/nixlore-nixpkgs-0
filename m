From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nxp-pn5xx: 0.4-unstable-2025-02-08 -> 0-unstable-2026-07-16, nixos/nfc-nci: cleanup module loading
Date: Tue, 28 Jul 2026 20:02:30 +0000
Message-ID: <542922.rc3668795597@nixpkgs.nixlore.dev>
In-Reply-To: <542922.rc3666265911@nixpkgs.nixlore.dev>
References: <542922@nixpkgs.nixlore.dev> <542922.rc3666265911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542922#discussion_r3668795597
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix

Oh, you are correct, I cant find anything upstream. Not sure where that info came from. Should we just use the date-unstable then without a version number at all?
