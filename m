From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-08-15 -> 0-unstable-2025-08-24
Date: Mon, 25 Aug 2025 10:04:57 +0000
Message-ID: <436691.rc2297685974@nixpkgs.nixlore.dev>
In-Reply-To: <436691.patch.723fc4c94b80@nixpkgs.nixlore.dev>
References: <436691@nixpkgs.nixlore.dev> <436691.patch.723fc4c94b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436691#discussion_r2297685974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -21,13 +21,13 @@ let
>  in
>  postgresqlBuildExtension (finalAttrs: {
>    pname = "omnigres";
> -  version = "0-unstable-2025-08-15";
> +  version = "0-unstable-2025-08-24";

@NixOS/nixpkgs-merge-bot merge
