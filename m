From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.10.1 -> 0.11.0
Date: Mon, 15 Sep 2025 06:07:56 +0000
Message-ID: <443069.rc2347959136@nixpkgs.nixlore.dev>
In-Reply-To: <443069.patch.caf5ced5ec34@nixpkgs.nixlore.dev>
References: <443069@nixpkgs.nixlore.dev> <443069.patch.caf5ced5ec34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443069#discussion_r2347959136
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
> @@ -7,17 +7,17 @@
>  
>  buildGoModule rec {
>    pname = "tea";
> -  version = "0.10.1";
> +  version = "0.11.0";

https://gitea.com/gitea/tea/commit/cc20b52ab3eddb01c06b491ece157316fde8de3e can you add the manpage if we are not cross compiling?
