From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 14.2.0 -> 14.3.0
Date: Mon, 22 Dec 2025 11:21:26 +0000
Message-ID: <473075.rc2639550165@nixpkgs.nixlore.dev>
In-Reply-To: <473075.rc2638509519@nixpkgs.nixlore.dev>
References: <473075@nixpkgs.nixlore.dev> <473075.rc2638509519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473075#discussion_r2639550165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -7,13 +7,13 @@
>  }:
>  buildDotnetModule rec {
>    pname = "technitium-dns-server-library";
> -  version = "dns-server-v14.2.0";
> +  version = "dns-server-v14.3.0";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

> It must start with a digit.
