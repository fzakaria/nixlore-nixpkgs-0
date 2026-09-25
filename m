From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bouncy-ball-3d: init at 1.0
Date: Fri, 25 Sep 2026 19:26:04 +0000
Message-ID: <566806.rc4107921736@nixpkgs.nixlore.dev>
In-Reply-To: <566806.rc4107725412@nixpkgs.nixlore.dev>
References: <566806@nixpkgs.nixlore.dev> <566806.rc4107725412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566806#discussion_r4107921736
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bouncy-ball-3d/package.nix b/pkgs/by-name/bo/bouncy-ball-3d/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Glossy, squishy 3D ball for the Plasma desktop";
> +    homepage = "https://store.kde.org/p/2373730/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ungeskriptet ];
> +  };

No worries, amazing you can do this on a phone. :D thank you!
