From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 09:02:25 +0000
Message-ID: <440535.rc2326684369@nixpkgs.nixlore.dev>
In-Reply-To: <440535.patch.a0317d844db1@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev> <440535.patch.a0317d844db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2326684369
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7029,6 +7029,13 @@
>      name = "Duncan Dean";
>      keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
>    };
> +  dustyhorizon = {

adding to maintainers needs to be a separate commit before the other(s)
