From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Mon, 10 Nov 2025 05:06:34 +0000
Message-ID: <458290.rc2508727490@nixpkgs.nixlore.dev>
In-Reply-To: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev> <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#discussion_r2508727490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    description = "Modern file management application built with Tauri";
> +    homepage = "https://github.com/joncorv/filera";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ joncorv ];
> +    mainProgram = "filera";
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```
