From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-cli-zig: init at 0.3.5
Date: Sun, 01 Mar 2026 01:13:18 +0000
Message-ID: <493300.rc2868107296@nixpkgs.nixlore.dev>
In-Reply-To: <493300@nixpkgs.nixlore.dev>
References: <493300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493300#discussion_r2868107296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fast-cli/package.nix b/pkgs/by-name/fa/fast-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +          ;
> +        hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
> +      }
> +    } $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  # zigBuildFlags = [ "-Dman-pages=true" ];
> +

```suggestion
```
