From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blowfish-tools: init at 1.10.0
Date: Tue, 26 Aug 2025 16:52:56 +0000
Message-ID: <426247.rc2301588082@nixpkgs.nixlore.dev>
In-Reply-To: <426247.patch.411cdc160cc8@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev> <426247.patch.411cdc160cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247#discussion_r2301588082
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7719,6 +7719,13 @@
> [...]
>      githubId = 10973664;
>    };
> +  eripa = {
> +    name = "Eric Ripa";
> +    email = "eric@ripa.io";
> +    keys = [ { fingerprint = "L2IODNAzlzi0tkpCy4LHixqMUhkEas9D3+mo4a+PQZg"; } ];
> +    github = "eripa";
> +    githubId = 1429673;

Validated this matches other metadata ✅
