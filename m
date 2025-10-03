From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lis: init at 2.1.10
Date: Fri, 03 Oct 2025 20:02:35 +0000
Message-ID: <447222.rc2403222393@nixpkgs.nixlore.dev>
In-Reply-To: <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
References: <447222@nixpkgs.nixlore.dev> <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447222#discussion_r2403222393
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +      eigenvalue problems that arise from the numerical solution of
> +      partial differential equations using iterative methods.
> +    '';
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ neural-blade ];
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
