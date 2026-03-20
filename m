From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole: 6.1.4 -> 6.4
Date: Fri, 20 Mar 2026 00:04:40 +0000
Message-ID: <498231.rc2963363624@nixpkgs.nixlore.dev>
In-Reply-To: <498231.rc2959656295@nixpkgs.nixlore.dev>
References: <498231@nixpkgs.nixlore.dev> <498231.rc2959656295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498231#discussion_r2963363624
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch b/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch
> @@ -1,32 +1,20 @@
> [...]
> -Date: Sat, 6 Sep 2025 17:51:48 +0100
> -Subject: [PATCH 1/2] Remove sudo
> -
> -Rely on polkit and sensible permissions
> ----
> - pihole | 8 --------
> - 1 file changed, 8 deletions(-)
> -

Also the commit message is being dropped.

Check online or ask AI how to properly rebase such a patch and re-import it. I'm on mobile currently and don't have a reference at hand.
