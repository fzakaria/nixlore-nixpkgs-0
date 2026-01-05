From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: 6.40 -> 6.90
Date: Mon, 05 Jan 2026 16:13:56 +0000
Message-ID: <477061.rc2662041004@nixpkgs.nixlore.dev>
In-Reply-To: <477061.patch.2ab02844b9e2@nixpkgs.nixlore.dev>
References: <477061@nixpkgs.nixlore.dev> <477061.patch.2ab02844b9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477061#discussion_r2662041004
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
> @@ -15,10 +15,10 @@
> [...]
>  
> -  version = "6.40";
> +  version = "6.90";
>  
>    src = fetchzip {
> -    url = "https://gdlp01.c-wss.com/gds/1/0100011381/01/cnijfilter2-source-6.40-1.tar.gz";
> +    url = "https://gdlp01.c-wss.com/gds/1/0100011381/01/cnijfilter2-source-6.90-1.tar.gz";
>      sha256 = "3RoG83jLOsdTEmvUkkxb7wa8oBrJA4v1mGtxTGwSowU=";

The hash needs to be updated or it won't work.
