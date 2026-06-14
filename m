From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.011
Date: Sun, 14 Jun 2026 11:52:24 +0000
Message-ID: <526443.rc3409486219@nixpkgs.nixlore.dev>
In-Reply-To: <526443.patch.f1c02cad9633@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev> <526443.patch.f1c02cad9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443#discussion_r3409486219
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3347,6 +3347,13 @@
> [...]
>      name = "Ben Sparks";
>    };
> +  benhaskins = {
> +    name = "Ben Haskins";
> +    email = "ben.haskins@spang.co.uk";
> +    github = "benhaskins";
> +    githubId = 179679961;
> +    keys = [ { fingerprint = "bnYZE0VGodlVwh/eUlqGQsAHeSE0hBPbo2EN2LrGu0M"; } ];

fingerprint here does not look like others in this file, i dunno either, just want to point it out.
