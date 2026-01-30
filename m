From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 15:02:30 +0000
Message-ID: <483099.rc2746703606@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2746658809@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2746658809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746703606
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,329 @@
> [...]
> +    python3
> +    zip
> +    unzip
> +    xz
> +    gawk
> +    rsync
> +    copyDesktopItems
> +    wrapGAppsHook4

Alright, then I commit this change 👍️
