From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Tue, 29 Jul 2025 13:37:51 +0000
Message-ID: <429005.rc2239865911@nixpkgs.nixlore.dev>
In-Reply-To: <429005.rc2238772337@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev> <429005.rc2238772337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#discussion_r2239865911
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/update.nu b/pkgs/os-specific/windows/msvcSdk/update.nu
> @@ -0,0 +1,47 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i nu -p nushell xwin

Why? It's just an update script. No thanks.
