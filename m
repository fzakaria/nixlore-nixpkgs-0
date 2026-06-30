From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtz: 2.7.0-rc7-1.48 -> 2.0.16
Date: Tue, 30 Jun 2026 18:45:33 +0000
Message-ID: <536652.rc3501098723@nixpkgs.nixlore.dev>
In-Reply-To: <536652.rc3501094720@nixpkgs.nixlore.dev>
References: <536652@nixpkgs.nixlore.dev> <536652.rc3501094720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536652#discussion_r3501098723
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -1,30 +1,29 @@
> [...]
>    wsjtx,
>  }:
>  
>  wsjtx.overrideAttrs (
>    finalAttrs: old: {
>      pname = "wsjtz";
> -    version = "2.7.0-rc7-1.48";
> +    version = "2.0.16";

https://repology.org/project/wsjtz/versions
