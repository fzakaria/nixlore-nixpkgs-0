From: "bingbongboink" <bingbongboink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 17:41:59 +0000
Message-ID: <456025.rc2466538157@nixpkgs.nixlore.dev>
In-Reply-To: <456025.rc2466360520@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev> <456025.rc2466360520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#discussion_r2466538157
X-GitHub-Login: bingbongboink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/Galladite27/ONScripter-EN";
> +    description = "Visual novel scripting engine, with support for English and Japanese.";
> +    license = lib.licenses.gpl2;
> +    mainProgram = "onscripter-en";
> +    maintainers = with lib.maintainers; [
> +      Freikugel

Added commit to change maintainers list
