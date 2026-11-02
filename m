From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-metrics: init at 0.43.1
Date: Mon, 02 Nov 2026 18:55:57 +0000
Message-ID: <562000.rc4446462122@nixpkgs.nixlore.dev>
In-Reply-To: <562000.r5741727396@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev> <562000.r5741727396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000#discussion_r4446462122
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -74,6 +74,8 @@
>  
>  - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
>  
> +- [AST Metrics](https://ast-metrics.dev/), a multi-language code quality and architecture analyzer
> +

Release notes are reserved for NixOS module additions, but this is only a package. This should be removed.
