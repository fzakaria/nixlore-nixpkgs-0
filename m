From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-16
Date: Fri, 16 Jan 2026 17:02:42 +0000
Message-ID: <480748.rc2699286347@nixpkgs.nixlore.dev>
In-Reply-To: <480748.rc2699272838@nixpkgs.nixlore.dev>
References: <480748@nixpkgs.nixlore.dev> <480748.rc2699272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480748#discussion_r2699286347
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0-unstable-2026-01-12";
>  
>    src = fetchFromGitHub {
>      owner = "yazi-rs";
>      repo = "plugins";
> -    rev = "68f7d4898c19dcf50beda251f8143992c3e8371f";
> -    hash = "sha256-6iA/C0dzbLPkEDbdEs8oAnVfG6W+L8/dYyjTuO5euOw=";
> +    rev = "75f6f7276fadf306597c2d2b4e264335fa0937cf";

It's based on the commit of the plugin itself.
