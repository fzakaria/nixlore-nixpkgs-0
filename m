From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-linky, nixos/ha-linky: init at 1.8.0
Date: Fri, 26 Jun 2026 19:46:47 +0000
Message-ID: <535785.rc3483756079@nixpkgs.nixlore.dev>
In-Reply-To: <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev> <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785#discussion_r3483756079
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/ha-linky/package.nix b/pkgs/by-name/ha/ha-linky/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = {
> +    description = "A Home Assistant app to sync Energy dashboards with your Linky smart meter";
> +    homepage = "https://github.com/bokub/ha-linky";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ratcornu ];
> +    mainProgram = "ha-linky";
> +  };
> +}

```suggestion
})
```
