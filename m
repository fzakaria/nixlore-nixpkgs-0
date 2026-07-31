From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 31 Jul 2026 16:16:48 +0000
Message-ID: <455683.rc3691803130@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r3691803130
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      comment = finalAttrs.meta.description;
> +      exec = "Cubyz";
> +      icon = "cubyz";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  # Change some env variables, move a bunch of stuff under .config for modding purposes

Redundant and outdated
```suggestion
```
