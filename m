From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver_6: 6.0.17 -> 6.1.0
Date: Tue, 13 Jan 2026 15:05:10 +0000
Message-ID: <478078.rc2686826486@nixpkgs.nixlore.dev>
In-Reply-To: <478078.rc2672512811@nixpkgs.nixlore.dev>
References: <478078@nixpkgs.nixlore.dev> <478078.rc2672512811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478078#discussion_r2686826486
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
> @@ -34,11 +34,11 @@ let
> [...]
>      pname = "knot-resolver_6";
> -    version = "6.0.17";
> +    version = "6.1.0";
>  
>      src = fetchurl {
>        url = "https://secure.nic.cz/files/knot-resolver/knot-resolver-${finalAttrs.version}.tar.xz";
> -      hash = "sha256-E9RJbvh66y+9OwBX4iEdRYUgUkHlCaDNQ0Hb5ejLXBw=";
> +      hash = "sha256-eSHfdQcobZBXS79a5mSopTeAXOQLX6ixX10NM+LEONA=";

This is roughly a `1 in 68.7 billion` probability :eyes:
