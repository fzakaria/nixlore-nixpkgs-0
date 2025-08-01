From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-icon-theme: 2025-02-10 -> 2025-08-02
Date: Fri, 01 Aug 2025 07:59:58 +0000
Message-ID: <429429.rc2247260072@nixpkgs.nixlore.dev>
In-Reply-To: <429429.patch.2bcaa2eb4725@nixpkgs.nixlore.dev>
References: <429429@nixpkgs.nixlore.dev> <429429.patch.2bcaa2eb4725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429429#discussion_r2247260072
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitesur-icon-theme/package.nix b/pkgs/by-name/wh/whitesur-icon-theme/package.nix
> @@ -32,7 +32,7 @@ lib.checkListOfEnum "${pname}: theme variants"
>    stdenvNoCC.mkDerivation
>    rec {
>      inherit pname;
> -    version = "2025-02-10";
> +    version = "2025-07-29";

No `src` update???
