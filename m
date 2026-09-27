From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kelbt: init at 0.16
Date: Sun, 27 Sep 2026 15:04:23 +0000
Message-ID: <563910.rc4115823334@nixpkgs.nixlore.dev>
In-Reply-To: <563910.patch.9726ef6b61a8@nixpkgs.nixlore.dev>
References: <563910@nixpkgs.nixlore.dev> <563910.patch.9726ef6b61a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563910#discussion_r4115823334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kelbt/package.nix b/pkgs/by-name/ke/kelbt/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Backtracking LR parser generator";
> +    homepage = "https://www.colm.net/open-source/kelbt/";

That is a 404
