From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 14:18:54 +0000
Message-ID: <428595.rc2234005223@nixpkgs.nixlore.dev>
In-Reply-To: <428595.rc2233985073@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev> <428595.rc2233985073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#discussion_r2234005223
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -125,6 +125,9 @@
>  
>  - The `wstunnel` module was converted to RFC42-style settings, you will need to update your NixOS config if you make use of this module.
>  
> +- The `webfontkitgenerator` package has been renamed to `webfont-bundler`.
> +  `webfontkitgenerator` is an alias to `webfont-bundler`.

Right, thanks, that makes more sense :smile:
