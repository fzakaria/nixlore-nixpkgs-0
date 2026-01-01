From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc2-smurf-detector: add package
Date: Thu, 01 Jan 2026 00:21:13 +0000
Message-ID: <475627.rc2656002292@nixpkgs.nixlore.dev>
In-Reply-To: <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev> <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627#discussion_r2656002292
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc2-smurf-detector/package.nix b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "sc2 smurf detector";
> +    homepage = "https://github.com/yourusername/sc2-smurf-detector";

404
