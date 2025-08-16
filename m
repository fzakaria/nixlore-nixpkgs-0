From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31Packages.apps.memories: 7.5.2 -> 7.6.1
Date: Sat, 16 Aug 2025 19:09:39 +0000
Message-ID: <434008.rc2280554646@nixpkgs.nixlore.dev>
In-Reply-To: <434008.rc2280514732@nixpkgs.nixlore.dev>
References: <434008@nixpkgs.nixlore.dev> <434008.rc2280514732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434008#discussion_r2280554646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -7,16 +7,17 @@
>    fetchFromGitHub,
>    lib,
>    replaceVars,
> +  php83,

```suggestion
```
