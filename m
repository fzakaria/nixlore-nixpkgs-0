From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Fri, 09 Jan 2026 17:44:13 +0000
Message-ID: <446807.rc2677069633@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2677069633
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
> @@ -18,26 +18,9 @@
>    webkitgtk_4_1,
>    wrapGAppsHook3,
>    meson,
> -  ninja,
>  
>    # check inputs
>    xvfb-run,

Unused
```suggestion
```
