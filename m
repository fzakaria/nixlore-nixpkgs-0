From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Mon, 12 Jan 2026 19:49:17 +0000
Message-ID: <472969.rc2683682905@nixpkgs.nixlore.dev>
In-Reply-To: <472969.rc2649335533@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.rc2649335533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2683682905
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/update.sh b/pkgs/by-name/ze/zelbar/update.sh
> @@ -0,0 +1,12 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash common-updater-scripts nixfmt-rfc-style zon2nix

Thanks, applied.
